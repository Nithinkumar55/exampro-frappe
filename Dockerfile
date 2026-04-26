FROM frappe/base:version-15

USER frappe
WORKDIR /home/frappe

RUN pip install frappe-bench --break-system-packages 2>/dev/null || pip install frappe-bench

RUN bench init \
    --skip-redis-config-generation \
    --frappe-branch version-15 \
    frappe-bench

WORKDIR /home/frappe/frappe-bench

RUN bench get-app https://github.com/lebmatter/exampro.git

RUN bench build --app frappe

EXPOSE 8000 9000

CMD ["bench", "start"]
