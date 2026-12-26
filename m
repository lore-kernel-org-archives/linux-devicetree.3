Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288727;
	b=cOHrGOptZUWyOEq3yooYF509NwPcdA4bW8zT4ayzCLqPc0loGuFW/rY4yoH2s/UWXz5E
	 9y4PpJuK0iiacWa/wmT1c0sIUXAVy0iHWFdkQt6XJ0NiMQknvuwK5wNV/91knjqhFNBb7
	 Bd6a+/SnA95L0t1EwDCFzgki7w+imXsq+SNUq+lVS2dax7AT33MU89LIMn6GYOLzADcDV
	 aX+wllh0BkaiRtfEl9WH9XVMPMpozonvZqqZS/LZHqcm+rci6lHvb8bUL/T9p3OEaxeCG
	 vGWbgvrM4wiy1g14fEki6zUK5ObYvF+Q2QMBQ9M9DwpZ3aC1GxVNBOa4wgl+RJpSHuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
	b=wT5tjrkx2ITx0tYT7k1Qh2V0BF5jJ4VjDJm7UKXI2XaW3vVO3mJgNocSFQ/zIUvCbX8D
	 hIjOe1vT/iqpJIguARgS8atvgxLSgL9HtR1YdQZfgn3VeeERXdP+hbwDMliEc4sBXVXAa
	 Byhz1kDk5Vp26ycgaCLmD51FCaX2ao4m3NKTyewqNZP3Wcyy1FHhiQigdRLg2B4ZxRTPf
	 Gv+MAtthL5iuplLmnE5GwOXNZoeqOGIZ4V2dik11SJH3W31gexh+ZTOmuOwCa2kgCyKdo
	 ru9J79oqStIBd6l+uFVTWI+M2Ye1KW84uhUteKLVV+5AJPYICIOoSeM9ecFc/6dFWlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkDcV+gz;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0BF606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 12:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkDcV+gz
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d03109f4cso2758104eec.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 04:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288726; x=1798893526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
        b=rkDcV+gzIr6GQtJ3A12mvc1azUUQTrmmATIQtyQE/jZn1k3q0LZ6O37kqhAorrJ4bz
         Ugyk4BXwC51pPUDpnNSc0Uhtd1npf9KB6Or7Dr/hogz5x9xERijWa8/Dy78GSpbn2mPa
         YN3LnMrKtCcqTOzN4AYCicgGF0k8SzXw+0EPKlzgTXvH+qTr2dxewld7jgNAs7/FVpsx
         sOyDr1oLe07I8W9boVCFul372cZ7jPbEYBtYIhJJgLRoK4Za8PT3g9lEOLvrzbgFrp9R
         1o6asl8KmwkIHTidmc2Y6QloNAaowQE8Y76jTXb7Q77k1Wl9F4SFOU1QNmZJ389+v/GV
         EsAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288726; x=1798893526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
        b=oTA3D2QT7kXNCZAwJ2xjcWkVTq6EawBgCyBoIjJnICHWobKdZ93MjC1vIrr47zg0DR
         /NC2Mi8sNJuqclzedPS2HRRXwEvZseDZnTVhHzphYcdYp4lg7/0LOAJFRoP+ff12dP93
         PUL24lFnaaSpmYy4CzYMvsjkh5H8SBBTQ2SpcdP4bjZIsoqhZ8J9GrqKZmdgXDFl/gnm
         T2N1L0nC8DmYepx04cOqMHDarK70URc3N36dBYrPWU9k7yiCXu2NpR15wqZSDy/++JSE
         a7iTIYSRqFcNmFasWZsloBYN/uuIQNCxWpm81Cf0JhJaaGKagyTjoMvA1OjiD027IvK5
         zo7g==
X-Forwarded-Encrypted: i=1; AL+hErHmygiQYxT6ejAPE9Lt4/dLKr0/yd+obQi9Pe7VG7okPBrZZaBE0ZinIB9aE+Wy4yo3q+3o+GJaNPbQ@vger.kernel.org
X-Gm-Message-State: AB4q+uG7M4Gd9KJt+QopeUP66NWiLhJKEeo/peCKzf6ZSvitVOgYYLVF
	IWp0iPetAoBuF+8alDi6dRWOq+uxUe/bWc+OmigxtpIQTqf+Vw/PxAply3ST0l51hDU=
X-Gm-Gg: AZFdTZf8WJWcsP4ti9xxU667mzXI+t9yz3b9UlJvGoV9gK67kelf1SJI/Myo6A2/UgD
	OYfKHT6APnNWiQVpVB7PzwZQSvvBBJoh1HWCc614KjfU2cOQXHYMDr5lV0EFF30Pr9mDDcZwkxQ
	i/LsAjBK8ovUnCURYfMfwnThxLoHT92uQE+e0LjB2UmwPL+/ElKeJ/Q5AndoBN+sOyS7RNzlIVt
	fuaJqtsdgL4T28jku+5Z1+AqVNl26WsOyOjvFz8RyV1jmMhc0F6UMtcfYTDJk7G8Ti42M93brQt
	5/KA0WXl4ggELeV7V/zi7jfi8/rKC3Xn2BueMd6VEoTZrspPxFkpdGfTz0hH5okHBBAIACcoIH+
	T1zycKxT3XsuEFDuvivKfZ9Zs35FXQpfTzIivi41VLzIOYOCVxLN+KUNfLMT3OpUU0pRf7fv9Ki
	yyyox62Q9BwmgXA6LGksgWzESqlc54k0/fPS/fahmQn0VCdokHIvXPonyKeVZFjPVuaNRvvoRLR
	dx4cdpSmPhdihLoklM84hyRMM6GJLOTacOnSVxBuqeJ7zhghlybB9t9Tulo08DzBHy/oM3k0OZ4
	3VwMN9Nh6ycMbxr5+zE5aN/Ka4Ico5gjtpIuOCibPKviLFCh1sVPsOgKH+kuevDYQXm80ng1WBG
	nhbcQJFMZ4UEHuNLKl0NO2nhQqtPaKrJCKfmbld2qgDe6MiS+hy66RqFdOs0c0H1/AQFNxo/9t8
	tcyzgmTis4dB/Ub4SfSk4WTg==
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr14860183eec.1.1798288725462;
        Sat, 26 Dec 2026 04:38:45 -0800 (PST)
Received: from localhost.localdomain ([118.69.116.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm76772181c88.11.2026.12.26.04.38.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 04:38:44 -0800 (PST)
From: Adrian Nguyen <thenguyen1024@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Casey Connolly <casey.connolly@linaro.org>,
	Adrian Nguyen <thenguyen1024@gmail.com>
Subject: [PATCH v4 0/2] power: supply: Add Qualcomm SMB1351 charger driver
Date: Sat, 26 Dec 2026 19:38:24 +0700
Message-ID: <20261226123826.63923-1-thenguyen1024@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Vsmart Active 1 (SDM660, PM660) has a second charger, a Qualcomm
SMB1351, next to the one in its PMIC. Nothing controls it in mainline:
when qcom_smbx stops charging, the SMB1351 keeps charging the battery.

Patch 1 adds the binding. Patch 2 adds a driver that keeps the SMB1351
from charging. Parallel charging is left for later.

Tested on the phone with a 7.2 sdm660-mainline kernel [1], plus
backports of the power_supply_desc.init callback and devm_kzalloc_obj():
- With the PM660 input suspended, the battery now discharges. Without
  the driver it charged at about 390 mA.
- After an unplug the charger goes offline in about 2.4 s. After a
  replug it is configured again within about 0.4 s.
- Unbind/bind, module reloads and probing without VBUS work, with no
  kernel warnings.

I used an LLM coding assistant for this series. It found the cause,
wrote the code and the texts, and ran the checks. I chose the design,
did the cable tests and reviewed the result.

[1] https://github.com/sdm660-mainline/linux

Changes in v4:
- Patch 2: fix races between status reads, the retry work and probe
  (Sashiko); read the battery info in an init callback (Sebastian); use
  guard() and devm_kzalloc_obj() (Sebastian, Markus).
- Rebase onto sre/for-next.
- Link to v3: https://lore.kernel.org/r/20261114112155.85068-1-thenguyen1024@gmail.com

Changes in v3:
- Patch 2: set the retry deadline and queue the work under a spinlock
  (Sashiko).
- Drop the Assisted-by tags; the tool use is described above.
- Link to v2: https://lore.kernel.org/r/20261021082841.79147-1-thenguyen1024@gmail.com

Changes in v2:
- Patch 1: drop monitored-battery from properties (Krzysztof) and add
  his Reviewed-by.
- Link to v1: https://lore.kernel.org/r/20261011072135.12757-1-thenguyen1024@gmail.com

Adrian Nguyen (2):
  dt-bindings: power: supply: Add Qualcomm SMB1351 charger
  power: supply: Add Qualcomm SMB1351 charger driver

 .../bindings/power/supply/qcom,smb1351.yaml   |  69 +++
 drivers/power/supply/Kconfig                  |  14 +
 drivers/power/supply/Makefile                 |   1 +
 drivers/power/supply/qcom_smb1351.c           | 476 ++++++++++++++++++
 4 files changed, 560 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml
 create mode 100644 drivers/power/supply/qcom_smb1351.c


base-commit: 0573359ca7a313cfe272982d817e128af914aac5
-- 
2.43.0

