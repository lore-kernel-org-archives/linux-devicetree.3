Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897332;
	b=3xAFdvQp2x9qgKbn5zEa1EJBvvCDGwQrex2oxJRww41fqGt0FaMqETZNoyDpbCf8WoCe
	 Sqqmbyd/1FFpQCBuDcIABD4MILmavwPtAyxy0X86wZLLFPU9u992Pb5d3QBy68NTyX9VL
	 rZ4dJYJn+0SPElEhSr22PShvTq1+l4fiuIkXt2aDSbEhFm3f7Kih7fOAy8U1NLQ7Q2TK9
	 odmZo2OH6knpHRLpYs76WKSpzYWkw6hfx+aVh2plR3pDdJyx4rGOSldHSn66MMATl1XMf
	 F6NCSgEW4c5UYANGetMwxUgVaDjM6Y7zgSIuioVds1sC+wrofjn+wE5uzOr2hy2QsnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pyWyxPlJDfTH67haV8TpxjyRg9F5syTmEB3QZgZIwCc=;
	b=ih6pswfFYGhXB1JpOC6MLsU7/keoyBV/vTajmapI7uqhrkuTmGgPS3Z8Cq+ZrmWfj+dG
	 +cDDMxHtxIrNCP4u4N4Ms69vaHOHGKKqHbT62q8OXlfvATHu7F+Wf7GZ5PElgVTy8G+Ju
	 bEeRp6makvut3Auf12Lu36i42Wfq+8cW3/OsU8euq4MlpfIx4yBHJV+hUwN/uv8G4ZHTD
	 M+7Kr+rJRmikEM6ClFjb2LSiQ7HIhEfCCTZQ4jdZKg5OryzBw/fhpmKi7E2Cp9MCAxtYx
	 CPHcbZcfztmiqpJExS/t+4z7Rg96ACCEK9Fjvqac0lpjRE0MU0AOoP11dfFq2uD0siQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWVCNHjW;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FE1606A684
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FE1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWVCNHjW
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1d6231bbce7so1496543c88.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798897330; x=1799502130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyWyxPlJDfTH67haV8TpxjyRg9F5syTmEB3QZgZIwCc=;
        b=dWVCNHjWNjkHF9KqOIvhgJ9/GqqbDlTPgPn8uEr62POi2Zg6j98I7Uy9kL2uXlNDQ1
         hsfn4MDT3lBCgDt+msgeJRhA3+MZiEBaxV6GcFS94Df+K+NUvitt02JmRtjwLAKlMo/a
         Cz9vjQGEH++lUJPsTTG/Cnx9aJDccBKO6uJ1GAif1RBX68qij6JRjAnXZ41DBQDlbj8x
         eE78N8NwI+XSAhmSuboiQ+PD4YpD+YtgIzHAOKT1jaWuk+Wf7rwcuL7maqpMsenOlct2
         /h/G/8BnGMr1k5qdwUPMU8BP7/+ZIg14+dZzpQy5NsJqY9sOInYp/fjAW5eBSrdd6i8Y
         LDUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897330; x=1799502130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyWyxPlJDfTH67haV8TpxjyRg9F5syTmEB3QZgZIwCc=;
        b=1gE8FcxsHao4wWV0ASWZx4CQUimX2YajpOyKSZlH4ZUe6o6ZjziKWK/dDJHcsqoD0s
         El5Ebohv/rAPw85s/K5sBx4Po9a/h/nqv7rth1paqRDk7JJPGgDePIw7cn54B9NgOSwM
         nv/DYV5+eNBlqEEcYIDMAbOYuTdxWJSLUzCnZEn7goZP1RM537KIpEZlOyBoA+rXNoZj
         kionLOk5e+I94vqKFYQryCzx8zs1tnsc8r+Or80eg31SVpwVNwtc6lf4t0JvjMXK7YbG
         G6m98oml+uaqKbZ2ieg10OyLYLEes74QzdhP7ndnq9lfZAH1IZegj/oa+hlpTJQCMMaX
         uwEA==
X-Forwarded-Encrypted: i=1; AL+hErEZbZFvdFOQX3o+JYvFiqZJ7Nkg6qSzZB1hlFdJYMujM2KzLix6UcMsOrIQS/eX9zVwbnarYJCIlbs2@vger.kernel.org
X-Gm-Message-State: AB4q+uGEqezGovl2yZe2mk2MZd2FnZNGwNJtGKGkUno7ZBA5fCL8YsIU
	JRrHA7xisdl2M/+pUQkHoH3fVtc+ld50pbwQhGDCSsajlrf+ijV57OD3
X-Gm-Gg: AZFdTZceFnFve74SAgp2oFLFZwGNn9GBDWVoY5/qe0RfkQUFUkTv2w+ke2HIC2FeOft
	UqjT5uzrPDCq6ENQ/vnreyyXvbAbDihv5BMWFLF8qHnXGQSHHqNSfMThTdA9vTx99pnxl4z7Ilt
	ng2qr9cx3stHbUqAfG9XCw6CXmWeXmEyQAG8ZhiJt93cHyE3SOMEgOvy8Wd+tsbmrbziIin6CLk
	YE522/5FPJG2rZc9/pjyKA7KlXFGN3hzVKhdEe50eStXeKnF60gpYAvlXf1njQWUiZzEvufp6Hj
	CBLLCTNdxu+nB55yplfZckp72Ha7L9L4IOk9W9oHANv5I6DsICKYeYV5rdnglLITofOj89zLZvR
	yw38hGESY1eY7xxKSUvCRsXO/yiJueOUPddhPGFdsl6AmwDwIYidj5OB3mCQCFeEVUUhiVxIVY0
	6G+5/HQT1Kzsfc8aagTpICw/EZZmE4mmmf7oORHDTpiRnxscL22ZJT9P8AXWKc/pzGjJX0ZjiKW
	kWASYjMAhtn0jK4XPzs9nGPs58FLn0hfkIAw2vZS3xr1oMn1ZdaLPjFcCZJkz5PXSYPyXQG1YiP
	V7wK/VnJrDxDD5AgPk9hCm1CjEjU5gdkskQL4LonFvZAkjnF5EUyPFbAwpCQzbypmNzdw2uNoXr
	UPqzte8PGIumtlP2U
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id 5a478bee46e88-38b2789b702mr58225964eec.17.1798897330445;
        Sat, 02 Jan 2027 05:42:10 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm109715292eec.11.2027.01.02.05.42.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:42:10 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Andrew Davis <afd@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michael Auer <mick@yoxcu.de>,
	Prachoday Sutar <prachodaysutar7@gmail.com>,
	River Zhou <riverzhou2000@163.com>,
	=?UTF-8?q?Matev=C5=BE=20Stopar?= <matevz.stopar@axis.com>,
	David Heidelberg <david@ixit.cz>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] power: supply: bq27xxx: add the TI BQ27220 fuel gauge
Date: Sat,  2 Jan 2027 19:12:00 +0530
Message-ID: <20270102134154.841c551bf1a3dd4e@lapis-mainline>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This adds the BQ27220, a single-cell CEDV fuel gauge.

Two things differ from the other gauges in the driver. The overtemperature
bits of BatteryStatus() are bits 10 and 11, which gets an option of its
own. And the manual gives AveragePower() in mW, but the gauge counts in
10 mW, which is what the driver expects.

I tested on a PamirAI Lapis One (RK3576) with next-20261229, with a full
battery on the charger and discharging at up to 860 mA. Voltage, current,
temperature, state of charge, remaining, full and design capacity, cycle
count, times to empty and full, status, health and capacity level all match
raw register reads. The average power matches voltage times current:
-3930 mW against -3931 mW with all cores busy.

Not tested: charging with more than a few mA, a low battery,
overtemperature and the GPOUT interrupt. Data memory updates are not
supported.

The state of health patch and the BQ27Z558 series add to the same tables.
I can rebase on whatever goes in first.

Utsav Balar (2):
  dt-bindings: power: supply: bq27xxx: Add TI BQ27220
  power: supply: bq27xxx: Add support for the BQ27220 fuel gauge

 .../bindings/power/supply/bq27xxx.yaml        |  1 +
 drivers/power/supply/bq27xxx_battery.c        | 51 +++++++++++++++++++
 drivers/power/supply/bq27xxx_battery_i2c.c    |  2 +
 include/linux/power/bq27xxx_battery.h         |  1 +
 4 files changed, 55 insertions(+)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

