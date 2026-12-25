terramate {
  config {
    run {
      env {
        TF_DATA_DIR = tm_try(".terraform/${env.TF_VAR_env}", ".terraform/local")
      }
    }
    generate {
      # tflint accepts only # comments.
      hcl_magic_header_comment_style = "#"
    }
  }
}
