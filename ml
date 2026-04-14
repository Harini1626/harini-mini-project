from flask import Flask, render_template, request
import numpy as np
from sklearn.cluster import KMeans
app = Flask(__name__)
data = np.array([
    [10,8],
    [20,9],
    [30,10],
    [40,11],
    [50,12],
    [60,13],
    [70,14],
    [80,16],
    [100,18],
    [120,19]
])
kmeans = KMeans(n_clusters=3, random_state=0, n_init='auto')
kmeans.fit(data)
@app.route("/")
def home():
    return render_template("index.html")
@app.route("/predict", methods=["POST"])
def predict():
    try:
        vehicles = int(request.form["vehicles"])
        time = int(request.form["time"])
        if vehicles < 0 or time < 0 or time > 23:
            return render_template("index.html", result="Invalid Input!", color="gray")
    except (ValueError, KeyError):
        return render_template("index.html", result="Enter numbers only!", color="gray")
    input_data = np.array([[vehicles, time]])
    kmeans.predict(input_data)
    if vehicles < 40:
        result = "Low Traffic"
        color = "green"
    elif vehicles < 80:
        result = "Medium Traffic"
        color = "orange"
    else:
        result = "High Traffic"
        color = "red"
    return render_template("index.html", result=result, color=color)
if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000, debug=True, use_reloader=False)
