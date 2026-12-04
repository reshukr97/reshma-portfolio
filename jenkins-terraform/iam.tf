
resource "aws_iam_role" "jenkins_s3_role" {
  name = "portfolio-jenkins-s3-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_policy" "jenkins_s3_policy" {
  name        = "portfolio-jenkins-s3-policy"
  description = "Allow Jenkins to deploy website files to the portfolio S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:ListBucket"
        ]
        Resource = "arn:aws:s3:::reshma-portfolio-303283746515"
      },
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject"
        ]
        Resource = "arn:aws:s3:::reshma-portfolio-303283746515/*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "jenkins_s3_attachment" {
  role       = aws_iam_role.jenkins_s3_role.name
  policy_arn = aws_iam_policy.jenkins_s3_policy.arn
}

resource "aws_iam_instance_profile" "jenkins_profile" {
  name = "portfolio-jenkins-instance-profile"
  role = aws_iam_role.jenkins_s3_role.name
}
