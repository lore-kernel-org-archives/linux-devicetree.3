Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635507;
	b=pf/kUHQTl/PY4jVIoNRZuZDAATU7WDEp4qLNRtMKKaVHfIn71VN20eIbuZxLgwVLLG9D
	 mkbcsuDJb609FwGw0MqPnD3s0vlWcnoOQPsLp1ad6slQ34D/2IEl34eaxzWz/nPx0gY1g
	 Gr0skenxlay/xqE3YerMhVkSaougf/O7ZqGY7L1qX1L0FhEKJOHR5TOj+zm6SQkf/aidi
	 COXOGZeOSe0cAI4R6RDjWFTA63gH0Hwg5L3JTwzeReNO4T257vdat0bc8E75PjDnsSafB
	 jxs5mzlPs6XbSkqt3tRj2A74YV6EomFDurcfYeYBeG0TjL/BYqZYApTbu7FboOnklBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PnYfE9InmMHJW00b5eJwRVD8C8+GFzlYhy+2iNJWe8k=;
	b=qPiSYKf7NxXkFo5EYovRzymw7NHkF9dxOvTKDzfLm/UhGPQY2LKvFghMvcTmrlf2I0gd
	 zZ1FVn1HaxhL9jVexXqPY9WFB/qsdzrPv2L0CAwtnuEMzLISZ+2UUcn0ax6pjVDAv0m6K
	 OWTdV4wOjctz97nWLTzcUkQJZtX+jS+vijK7tuH18yxJy2NAoTP9dSh4LlSUOTKkbKyDM
	 D6eOz7w2mWOZvENL1Hn128HeFVdCg47ccpvLraKFYdcIpQHftBhu5xlkvwviVIsmLae9W
	 FgcseaSe254WPe09J2TU/RyJOt91AgD/OQEPnB6FWc/aZGJTymljKlXB5HYMspFp/3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=GDWlYpCs;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B5F606A326
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B5F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=GDWlYpCs
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb61185057so17378415e9.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796635505; x=1797240305; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PnYfE9InmMHJW00b5eJwRVD8C8+GFzlYhy+2iNJWe8k=;
        b=GDWlYpCsvYPJ5DKu+LNbaN7FXdGWHqWoH9rJxZXgnfvCDbf+XfOY0BrAjwZvjLMio6
         BBHgNVS5YeY0LeMtAGk8wUM0K3qXLS8myVmeLD4tuWO5Up9uAnMQJWwhTCWOatSCunYf
         G2IVElifxPPVvP4pDO5WYSYNh1vlevx8uMcv8uw1hc4nBsjI/MnolCYjeacAIbfgDCQP
         UgYqB3s8txrQrv1ODTMpvc/UEm1k4gcdMxUUy8G+iDE4seZH5bnBJMjDW9pBt7P6d2qU
         M6lir6xFXM5/H0hf6RSkgkF+eB4/ja59zC1z7zgBNZL9DlyATkNehi224Ts3Qvz8XR/k
         YPQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635505; x=1797240305;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PnYfE9InmMHJW00b5eJwRVD8C8+GFzlYhy+2iNJWe8k=;
        b=DQEGpx8B7sXFWQlJ1cnwRktur5dobUVMikJRjEH8a5xPDablNSjIx1g/jkfw0PIZi7
         rVUC6WNjGES0gZXzAicS2Ud2DBJcz0lA6EAebf8IGx3xiLemC4VGnKtQVlJVIOI6x6tH
         jDNWlRFwRmIJT1dwKGM00zUWUh/7uDoumVH5992yE3dc+1PIgU5VaTq6t+WgnQ15du78
         5Pq9LtgSBl9Pfi4ydiwRihfSKcMmY9EaNPjcAu8N+dFBt8B1tYRiPZgt7MR8jLDAp/9f
         gBKdzaaZ4mmiJHMzd9imY0SSVp2JkM4fo8MCvTbYs21cppP7koL2TADAy1RwI76ubwZ3
         IrTg==
X-Forwarded-Encrypted: i=1; AL+hErGpOuCje4ZpkQ7qq80EKiw0rKEZzK1vJt8VpQiXl3Cdeq2ZAh/OIBYIXQKa0sGMJlrqUOPbrUSNWaf9@vger.kernel.org
X-Gm-Message-State: APuU4Z97sG6tBO8owQkpiGJHojiTvT7UC7TldbB3rpndrBGYhWBh/oft
	3s9Lf1sRoujvQjqud928IlgDqxdFXFI9PHqHDFKB4upDIWeohZmyk+OE3+jOJymdw14=
X-Gm-Gg: AZFdTZfyIGXG+15Cv8NTGeb6j6V2/A1wZ6vOqQJc3o32qX/ksz8xONNda5KkhGNUgll
	1jVZQy2LQFIptafIq3L4GPOMJZmfkc7gVr4BatHLuqhcXbui9SqufAF8njaKKav341U8e5vanby
	xLtw7+/NWWuYicKLIks5Ye2A0qV+PbhFS6jw6LGRWBwjcmMT23eNjD0W9sNIbB/5OywoILJ4lay
	X2RKNLFGobU5WVHAMvmW5vrP75u0jp5nPjs9WyzPUJhABSizdLsmdL19JmjWQrciIxDNkXSOite
	R8EIbvd8s8lI2CEm7SqonxHYge0ZPu9sD0SgflFv/UbmTi1903A3VJqPcBRw/Ws8gGgDXl6Sat4
	u26mUpNC5EGmjCvtSwNAcBDYYx+8Ezf370EILZlEpLkPT/znJH3i5dAjCPWv36e2oquwly0ktFm
	PM7HLSlMNQqhXUREBbvgn4F41FhsGD7nQm5CPZn54Q8IYizksAunbhvpu/pr1YM5zzJnLISOsUH
	RU1IGdIlwjlONi5xi04vR+x9IOYPgT3dsHiqPEQIzuHOTiCTbqEfGo0wLmc6GNxzCgdL7va0RUA
	b/GX8GEGTBCljlxxYjB5lKtCLltlNEniSpiMUqySRCs746NuTGUHE0PkjniuUz/qGr6Oou87T3e
	2Y6RUf9xA
X-Received: by 2002:a05:600c:a106:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bbeb8cf96dmr149629455e9.28.1796635505241;
        Mon, 07 Dec 2026 01:25:05 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm647058565e9.11.2026.12.07.01.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:25:04 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v2 0/3] power: supply: battery: Allow separate charging
 limits vs. discharging
Date: Mon, 07 Dec 2026 13:24:44 +0400
Message-Id: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBCFr0JmbU0LyN/KexgWbRlkjEIzrURCu
 LsFL+Dyy/veeyt4ZEIPTbIC40yepjFCekrADnq8o6AuMqQyLZSStTA6BORFxJRjGvDlBB9iVvb
 2knc5ZjqD2HeMPX2O7Vv7Y/82D7RhH9yNgXyYeDnOZ7V7//zMSkih66LUpqtMJe21f5JzyOcRA
 7Tbtn0BLZ7/utYAAAA=
X-Change-ID: 20261109-battery-charge-temp-range-37fc54d4e3a3
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701; i=alchark@flipper.net;
 h=from:subject:message-id; bh=NjrbpwAnEyIIdpm2PGgvXbbmGT5Ox3+ooubq1RLA39w=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWSLVWeJNIudCXOcaPughFv+3R1NQfVN0qL3bN0ddBXi+
 Mymsep2TGRhEONisBRTZJn7bYntVCO+Wbs8PL7CzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 RjrGOkYMXJwCcFsnMfwP61j00K9i4kWeybM2PZj8yuvP+iu5jsfXvPGaPz9z5nfVzwx/uH9lx+6
 rnCbYxJBUcrol0O3LRh6x88fkBSeWtqt076rkAwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Some batteries specify different operating temperature ranges when
charging vs. when discharging, e.g. charge at 0C to 45C, but discharge
at up to -20C to 60C. Current DT bindings and power supply core don't
allow that, so extend them with additional properties so that a separate
limit could be programmed for when a charger should cut voltage going into
the battery vs. when the system itself should shut down.

Additionally, allow the DT to specify voltage/current limits to be applied
when the battery is being charged in the "alert" band (either high or low
temperature, which often requires derating especially at the low end).

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v2:
- Rename charge-temp-range-celsius to charge-range-celsius (Rob)
- Rebase onto next-20261204
- Link to v1: https://patch.msgid.link/20261109-battery-charge-temp-range-v1-0-a967abd8b80c@flipper.net

---
Alexey Charkov (3):
      dt-bindings: power: supply: battery: Add a charging temperature range
      power: supply: core: Read the charging temperature range and alert settings
      power: supply: samsung-sdi-battery: Set the charging temperature range

 .../devicetree/bindings/power/supply/battery.yaml  | 44 +++++++++++++++++++++-
 drivers/power/supply/power_supply_core.c           | 16 ++++++++
 drivers/power/supply/samsung-sdi-battery.c         | 12 ++++++
 include/linux/power_supply.h                       | 16 ++++++--
 4 files changed, 82 insertions(+), 6 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261109-battery-charge-temp-range-37fc54d4e3a3

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

