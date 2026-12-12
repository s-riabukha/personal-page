import yaml
import sys
import os


from weasyprint import HTML, CSS

def load_cv():
    with open("cv.yaml", "r") as stream:
        try:
            cv_data = yaml.safe_load(stream)
            return cv_data
        except yaml.YAMLError as exc:
            print(exc)
CV_DATA = load_cv()

def render_pdf(
    source_html_file="./output/cv.html",
    output_file="./output/cv.pdf"
):

    html = HTML(source_html_file)

    html.write_pdf(output_file)

if __name__ == "__main__":
    source_html_file = os.path.join(sys.argv[1], "cv.html")
    output_file = os.path.join(sys.argv[1], "serhii_riabukha_cv.pdf")
    render_pdf(source_html_file=source_html_file,
        output_file=output_file)
    print("ok")
