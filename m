Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719569;
	b=aHxi4kD7Whrxhn45DpgW1WJo6WQGsli9aO7QkSubP1l0ztn1TQ06/doxn5C0arAlBkzb
	 On05W/p+ZKsOZclo0s46H9fZ9MneFUNEJTIABYa2uIGd0CPnpwSYtzVkXm8bjkBb+34u9
	 yxAAe0e1ILA6O4UOqIQ3xkGPhHy665fC+w0DGMkQNJgyLIxkMr/tCMWDqyLa3IYyWMRz2
	 eUnjjYmKEp/u4gwldRzKZy7LTqns38iBPIx9jN3QUBYS/NRSYEzezQZ3Tmmqjp9c9wziD
	 Hr2C0pgROH1SB7hmYrAZ74MOC9FSP8SsGpDkO5wfBmlJikwQXGYTysBfXkh/3VfNoAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t81KjCZPppuYfbEypdRxFTsf2N7b1xx7hNSKq9vcjXk=;
	b=Y6ZVrteczN8Fms5JItF7rU3HmynAiK+dgymtJzmkFRlcSq8GnSIsKR7+YuXxvLzhsIRD
	 7xZsRpjozxlUyElYthnZ1Z+YK+0Tapr4nbl7O2pLkbTUx8imie4YOfy0VFqaEndz5f01n
	 aycl2cTUEX10oJuTqPV58XcCzvYun/UJgzcWAghwG7cDMuCLsMwgQVnEfchiCDFYcTgmk
	 4wBhSq84mwvNRv8O6QvyoPFmNTXNIopbXP+cyy2ZkO1sjvmdN5rqlfOEOMj/IUwP/dVTB
	 PupjLFVovOpCBGnTYb0l04HAmZywqYqd2OoTudDrWFv8UMofklJnLnGU/XFgaIeKIjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5QY6jHh;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACF5606A333
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACF5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5QY6jHh
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4069505c88.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 14:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719568; x=1798324368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t81KjCZPppuYfbEypdRxFTsf2N7b1xx7hNSKq9vcjXk=;
        b=H5QY6jHhPQJtl1E3Q3fgT3UrVavIHPvw7JYkR3hx8f1MpqWUNaagVXHBxtsegpYjfO
         RG47ejoRWPz2xbxja9zO8Nut3Y91xhFmUkijSy+0DmXjIowhpKgRqtlcRUBwIjP/xePy
         owZtRFcerEfMMjoW/xBw83Nvyoi/J+jcxj5zpYxwTD2uhlHyKAcpNl/7n8o7rtGUXHvd
         ZR/B+GxFxzwaKwmqiXJy/WFU282VflA+4DAPE2rpx/nXy3gZ4cx5ycbsIxs3F3fhwNIS
         OvomBmZEl66y1LJDTzPIkzh2btfIflQp7iQ4A4PqIx9n21dMF0mSk4NmP0cBXB1qGqKI
         ppPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719568; x=1798324368;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t81KjCZPppuYfbEypdRxFTsf2N7b1xx7hNSKq9vcjXk=;
        b=bY3ouckwaTPjsC5s7OByc7EMD+4LI7Bu/C4i1VoT9bnhmpks2YJxRyk8I2hPzxtW3m
         ZzkgRTuvjQfdPA9re+T/tJFcWcppWCcAhOVpfHzaLtUrxufhkuwxixKwuFdf482nJKzp
         sHQBmpxblAsMbWap35xE7LpTbh0K9wMw3tfcMlmxPLIZBy0EgbODWCGqZgk8xa9FUfZi
         2m0O/m69gSBQNcto5pBpL5qMTx0lh2wHiIlIWNJGFbdAW60hLKRonVLyOWz2SWypjrdX
         QFYgyaDuvatK2dfWIGvFJx9QVAftVl2JN4QBEhR2lTTXNpajU6jQP2el3uuQt+fwAuSo
         H6jQ==
X-Forwarded-Encrypted: i=1; AL+hErETUAoSdc3V6K/ym3tSLmxpZxOvIRiQE7Qs8cLmFUXM83NIiBpIvtiWdgtx/SX6LVI0J8tHarqA9s5I@vger.kernel.org
X-Gm-Message-State: AB4q+uHIXrRp0jglWPozRNe74T1bYMe7EE5uh+vRG+AoDGsF3miCSaRt
	ova8UkSvICpoImdmNcu9QjkVt2aMrcWoZNEVwW9TdjOtBlaZfqyf8pPP
X-Gm-Gg: AZFdTZdz9owswPIWbznu6+PoZSaqYWZUsQsAKphr7R4UpOzbUVlMje5T3ne9MjASZfF
	DMxL0KLwyLxSiH1iipKwYKVY00xBMQnVX1kwDJ4vgrJ1Usk402ssvEO5Va5nUu+pANMs+qEd+e2
	xBoogC5itaqBVFqT4uE8GHxcpyu9mqtRJ0tRfa+mfmbuOu5ttEsWjkdGtr75BemRvv98m10Y5PJ
	Tyl4LqaUUf/jGO4mvUjEkX3EGxUZOLdeyZve+N9nNjmNJ8tYTigQaootPVDF+I+fAqZ3vvUemrW
	iiSw0IJXJQvIlS/KOgEDmrBjfQJkPqrXb8JDfQcfwIkOX4yEed9ZDfDlOY107cNMBtN0kKMJqWc
	zG7P7D9cfymN7qJwMmh+PQjmf8hu9wWA/VWtQ7l1vN5/LNDgOwSCqwn7yQLm3p7PfE/FRVAoagT
	Gt6fleLkcX1GlRV1eVP4dFjDSVXlyuMgDwOKDv3137cg7hJ1nm4rKweePklkx03MglDPt8O0QS+
	P0Pdyy7gmhJKZWj0lCXZ82toYkPh6MtpIzqUk40re53ydhSULy6SpSy5kt8I+gzkb/kxgMgaG78
	7forrtF4a6PFkN4Iy4iJWUmqCv6cvBOF9S4pfLRAEMsFD+gKkg==
X-Received: by 2002:a05:701b:2714:b0:1b6:2e5c:5464 with SMTP id a92af1059eb24-1c14fa29c5cmr3316435c88.18.1797719567477;
        Sat, 19 Dec 2026 14:32:47 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:32:47 -0800 (PST)
From: takanashi-tetsuya <isenasakujp@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: takanashi-tetsuya <isenasakujp@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] arm64: dts: qcom: Enable UFS, Adreno and Iris on Xperia 1 V
Date: Sun, 20 Dec 2026 07:32:32 +0900
Message-ID: <20261219223238.1640076-1-isenasakujp@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This series enables internal storage, GPU rendering and video coding on
the SM8550 Sony Xperia 1 V (pdx234). Each change uses existing bindings
and can be applied independently. The GPU and Iris need firmware from
the device. No firmware is included.

The reference device is an XQ-DQ72 running Sony 67.2.A.3.178 firmware.
The supply assignments and the HS-G4 limit were checked against its
Android device tree. Earlier downstream builds with these nodes booted
from UFS, ran Turnip on the Adreno 740 and exercised H.264, HEVC and
AV1 decoding and H.264 encoding. VP9 returned an extra empty buffer on
startup in those tests. A downstream driver workaround is out of scope.

The series itself was built against qcom/arm64-for-7.5 with arm64
defconfig, W=1 and CHECK_DTBS=y for this board. Existing DSI and
PM8550B Type-C/VBUS diagnostics were unchanged at each step. The
resulting upstream DTB has not been booted on the phone.

OpenAI Codex helped extract these nodes from the downstream port,
compare the compiled DTB against the original board and the device
snapshot, and prepare the patch descriptions and this cover letter.

takanashi-tetsuya (3):
  arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable UFS
  arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable the GPU
  arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable Iris

 .../qcom/sm8550-sony-xperia-yodo-pdx234.dts   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)


base-commit: 457855803966543b2fa0d6407e87df50820ec572
