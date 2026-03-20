cd C:\Users\dn980\PycharmProjects\PythonProject
export PORT=5000
unset PIP_User

if [! - d "venv"]; then
  echo "Hello developer!"
  python3 -m venv venv --system-site-packages
fi

source venv/bin/activate

if [-f "requirements.txt"]; then
  echo "Posmotrim ka...."
  pip install -r requirements.txt || echo "Nope!"
fi

echo "Starting application"
python main.py