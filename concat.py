import os

dir_path = r"C:\Users\Dell\.gemini\antigravity\brain\f6d528b9-cfa9-4f29-9d26-baf502bc63b3"
output_file = os.path.join(dir_path, 'TongHop_BaoCao.md')

files = [f for f in os.listdir(dir_path) if f.endswith('.md') and not f.startswith('task') and f != 'Master_Report.md' and f != 'TongHop_BaoCao.md']

combined = "# BÁO CÁO TỔNG HỢP: FPT & SSI\n\n"

for f_name in files:
    file_path = os.path.join(dir_path, f_name)
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            content = f.read()
            combined += f"\n\n---\n\n## [{f_name}]\n\n"
            combined += content
    except Exception as e:
        print(f"Error reading {f_name}: {e}")

with open(output_file, 'w', encoding='utf-8') as f:
    f.write(combined)

print("Đã nối file thành công vào TongHop_BaoCao.md (chuẩn UTF-8 không BOM)")
