# OS patching of the docker host with SSM Patch Manager. unattended-upgrades (Ubuntu) already installs the security updates every day;
# what it does not do is the reboot a new kernel needs. On its schedule this window runs AWS-RunPatchBaseline (default Ubuntu baseline) and
# reboots the host only when something requires it. All containers come back by themselves (restart policy, autoheal); the sites are
# served from the CloudFront cache meanwhile, only /admin and the forms are unavailable for a minute or two.
resource "aws_ssm_maintenance_window" "patch" {
  count                      = var.patch_window_schedule == null ? 0 : 1
  name                       = "${var.project}-${var.environment}-patch"
  description                = "Scheduled OS patching and reboot (if needed) of the docker host"
  schedule                   = var.patch_window_schedule
  schedule_timezone          = "Europe/Warsaw"
  duration                   = 2
  cutoff                     = 1
  allow_unassociated_targets = false
}

resource "aws_ssm_maintenance_window_target" "host" {
  count         = var.patch_window_schedule == null ? 0 : 1
  window_id     = aws_ssm_maintenance_window.patch[0].id
  name          = "docker-host"
  resource_type = "INSTANCE"

  targets {
    key    = "tag:Name"
    values = [aws_instance.main.tags["Name"]]
  }
}

resource "aws_ssm_maintenance_window_task" "patch" {
  count           = var.patch_window_schedule == null ? 0 : 1
  window_id       = aws_ssm_maintenance_window.patch[0].id
  name            = "patch-baseline"
  task_type       = "RUN_COMMAND"
  task_arn        = "AWS-RunPatchBaseline"
  priority        = 1
  max_concurrency = "1"
  max_errors      = "1"

  targets {
    key    = "WindowTargetIds"
    values = [aws_ssm_maintenance_window_target.host[0].id]
  }

  task_invocation_parameters {
    run_command_parameters {
      timeout_seconds = 3600

      parameter {
        name   = "Operation"
        values = ["Install"]
      }
      parameter {
        name   = "RebootOption"
        values = ["RebootIfNeeded"]
      }
    }
  }
}
