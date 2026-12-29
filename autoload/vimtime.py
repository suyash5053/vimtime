import os
import uuid
import time
import yaml

DATA_FILE = os.path.join(os.path.dirname(__file__), '.vimtime.md')


def read_data():
    if not os.path.exists(DATA_FILE):
        return {'todos': [], 'sessions': []}
    with open(DATA_FILE, 'r') as f:
        return yaml.safe_load(f)


def write_data(data):
    with open(DATA_FILE, 'w') as f:
        yaml.dump(data, f, default_flow_style=False, sort_keys=False)


def new_todo(desc):
    return {
        'id': str(uuid.uuid4())[:8],
        'description': desc,
        'status': 'pending',
        'created': time.time(),
        'started': None,
        'paused': None,
        'completed': None,
        'time_spent': 0.0,
        'time_entries': []
    }


def start_todo(todo_id):
    data = read_data()
    for todo in data['todos']:
        if todo['id'] == todo_id:
            todo['status'] = 'active'
            todo['started'] = time.time()
            write_data(data)
            return True
    return False


def pause_todo(todo_id):
    data = read_data()
    for todo in data['todos']:
        if todo['id'] == todo_id:
            todo['status'] = 'paused'
            todo['paused'] = time.time()
            write_data(data)
            return True
    return False


def resume_todo(todo_id):
    data = read_data()
    for todo in data['todos']:
        if todo['id'] == todo_id:
            if todo['status'] == 'paused':
                todo['status'] = 'active'
                todo['paused'] = None
                write_data(data)
                return True
            return False
    return False


def complete_todo(todo_id):
    data = read_data()
    for todo in data['todos']:
        if todo['id'] == todo_id:
            if todo['started'] and not todo['paused']:
                duration = time.time() - todo['started']
                todo['time_spent'] += duration
                todo['time_entries'].append({
                    'started': todo['started'],
                    'paused': None,
                    'duration': duration
                })
            todo['status'] = 'complete'
            todo['completed'] = time.time()
            write_data(data)
            return True
    return False


def delete_todo(todo_id):
    data = read_data()
    data['todos'] = [t for t in data['todos'] if t['id'] != todo_id]
    write_data(data)
    return True


def list_todos():
    data = read_data()
    return data['todos']


def add_session(session):
    data = read_data()
    data['sessions'].append(session)
    write_data(data)


def get_sessions():
    data = read_data()
    return data['sessions']
