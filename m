Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790128;
	b=Es+2f+Ay/G89+qqehsHlB369OilvJEpODkmgE61Kc8n/mxgl2ECMTJYy6mCB+h3gr/iP
	 KYlDwlbpTYlJxFSzOE4edISnV0i9zhua+EYR3wlhx4pSMYIJJBamPOsXunuQf9VP7Rbc7
	 +oNpX0YHodsbu/ax8RykS4pfkvNp++HIdxmsQ+z2v1qiYf0Kd2Gz8FFfU9yUsAefGsRaQ
	 sKTxXycs7J/W3QKtp60RbJVmKU5xEpFtAeMBnrOWQU9gA69vOZ3FmSgX+ocEzwrwl/EVD
	 EV7LXM68libKQsMInqu3MGs1tQDPfsK5kF4EWXxvcIVteC0DDWeWOHlGCTjdU6dmM9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=le44beLBdqIhpYcCcm8xtFzY78ENLcWQVetOFRqI1mI=;
	b=aZOO0Qe8igAVt7Qe9bYyn9jrebUStDvWO7JKyULKGvKpuoQj/uJAxBL+JsUyuPNSpXCO
	 T6dn4qxb/SNoyVuVrQYj62URARFe3H6KaANKv/1HtWyLQfCZ1Hsc+dwTxZJEzUYKXZUYk
	 vA/N/FHnEkjAUZqneIwaLWzST8bD06O6vtsvbHM3F6pXrUmv7RDegZWgocYkQ2VEp2ssA
	 JZG0P11+QhMrotDb8SbTOlgY1g7Nb+hs93BEAy9ULgm0v42XB4s0gVqZlyOGxCvCRvwOU
	 Dt5FaUJxN0P2IA49k73cR6DokQ5O2jvTNVYKMy9SrV2dpt1HfZmEhqBF52fNYl1oXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV4aCJ6v;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C9E606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C9E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV4aCJ6v
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38abd922fc3so307126eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790126; x=1798394926; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=le44beLBdqIhpYcCcm8xtFzY78ENLcWQVetOFRqI1mI=;
        b=mV4aCJ6vNtkOYLwvBpB6BrwUQzFSm9mCce+74RJ9WQqVGGRuVWVevHoCe6J6kDif7n
         g8FhdcNOWruZLOiICgqTmbfKdHXP5ylbCJzZlpFKsh3ZbtrGHCtcnrOoaQee8XmMIdS8
         a3lRq7jQ2ZAt81I+ALY012+VZjQsPfanDdO8Wb0+1QE3pRTVBFOXDHzinR4rTZUJMSst
         RvnFIdYNIJPrMw+8iLc79YZfqQ1m/v/lc7dtuNOYAKwEEyKO4CY31LYFI43bxguXk4wS
         P8MHD4oXMPMAn4Srsk7zqkeUyyKQXsucBwoqnB22IlO6cRS7w7sNA8Q+Bi+NqDZZTxj1
         JSMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790126; x=1798394926;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=le44beLBdqIhpYcCcm8xtFzY78ENLcWQVetOFRqI1mI=;
        b=HuvMp5r0XnIcsp2Zsx8EtqPGIy5QKMXfyDTM/pD5q0sPtfJmgB1eDBYfVLbOneZ8Rz
         Qbgs9a7CAYBC/SZcaAoAqlUA+kzAsrDgqBlyKr+syGWk6l0RrMmOxPgCpGHC2iB3KUnu
         wDHsCYvELhjDpIY7mJLUt/+tBL6cz4ZNM2PMPHeV6VRHkj74FSC6TB4FCybdnuj4HBx0
         brAaK9vi30z+HsQgY8kKxwrz3UI542UNjJbjmIouYdlIkoWH09HULiG+F7Na1JeiiAfZ
         7E3zv/CcwwSojSVRPT6g3PrsiQGmgKkPko7XRsKlqmkhh7w8PJRWMNEWBbkDKNFVVUpc
         gl+Q==
X-Forwarded-Encrypted: i=1; AL+hErFfM7IixfCYkcb6f7GIQyXtHYlHlYzJuOE5qdc1ZfJMj0oihQY1o+l34yXET17h1SrXo8gH+fGOfph2@vger.kernel.org
X-Gm-Message-State: AB4q+uFZoxKB3kXhOH+MCmZI0s2ggCtf6UitzGboPQ7ryVNWLZg5Jtxv
	W+XQ08aEfvh/C+StLy/4tF56aQYAW+7Zm2B8yH4yRjdIZDoge3AJ+M2s
X-Gm-Gg: AZFdTZf23ANBzN6NPWBRNgrdueLqsu75zBIuDPRCtNMJGW4xsXCGGT6sIRjaRd1vOUC
	ACI9K3vJmrJKaIhHDQg22UTTi8ch43kPdQmpndx3xv6EeUW3zEyyKzh57pextvnhIlQtKdlOSML
	Of7ji3MmYIFra25S+eBntHVlKCoqrz49H/e+/ixWkAyfh73CNkGvCuJbX+XwE9I22eyFV34BBHB
	ER4/pvJFLrUKl46L/cKRjTteJ5+EKUovbrtkCbliD0qY0CfV5Injp1/D7n/+MvbbAjrfpZfPrvK
	lXMCHMcoS7sUQuM/prbSKKBrX4Fj0/FcvkwRX5xki69pjggb4y91K6Wt727wB6/0wlpoNMHihM1
	aJD+zdQItwK772AeZxoTkrhPf18ViO/i6wGJOWsqFl7K43p16/o6bPKD3VmJ7U4dEkH/QwwjvfY
	/FIIL11Wqw8h8H4p7CKekIunCvkTLXcFTEOy35HvXgPcJCOmro8LASsTwxt9ZV/vo8iRelqc5gJ
	+j9gBUHKvwDXaB29MyZa5Xm4ed3ur4tJHoj+UN4iQIhXUMKhkFSTI7Y3GLunoJNLUBTXfPb507I
	Z0ttOdM3stZ6lVC3XYrEe6b6JvfChJjxqmlV4Y18Vx7pWLSrpsLyno7Q0Wzr
X-Received: by 2002:a05:7300:7243:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38a9a3624c8mr6908627eec.26.1797790126228;
        Sun, 20 Dec 2026 10:08:46 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm17417686eec.19.2026.12.20.10.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:08:45 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH v2 0/2] SDM630: Add the SLIMbus controller
Date: Sun, 20 Dec 2026 15:08:38 -0300
Message-Id: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQqDMBBFryKzbsokQtCueo/iwiRTnWK0ZFQs4
 t2rdt3lg/ffX0EoMQncshUSzSw89DuYSwa+rfuGFIedwaCx2mCuJESbo5KOo5tEucKXtkCNSA7
 20TvRk5cz+Kh+LJN7kR+PymG0LOOQPufjrA/vb3zWClUgqnWpS+Nyujex5u7qhwjVtm1fv4jsu
 L4AAAA=
X-Change-ID: 20261203-sdm630-slimbus-b8c9680100eb
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797790122; l=2483;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=vbjqDaz6PBCJ9E4sNR3KY/gI5dbgDhy2iIz92SIfQPc=;
 b=D9TwY5h5d1IUT/utt4Mur0NrrGzzSZTZtIbB96LarIGn1Tu/n7blQ4/ZHmhphZLQCjpJFgYPw
 CmRCNNp2zr/Ai05qJcBsQJIofr5XZwWedc3ER+ti5Kbb+6VJTYJo5Eg
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

sdm630.dtsi gains the SLIMbus controller and its BAM, both disabled, and
the binding a compatible for the SDM630's controller, with
qcom,slim-ngd-v1.5.0 as its fallback: the driver handles it as it does
that one.

Tested on a Motorola Moto X4 (SDM630), whose board file is not in
mainline yet, on sdm660-mainline's kernel: the controller registers, the
board's codec gets its logical address and a stream plays. It needs
"slimbus: qcom-ngd-ctrl: Restore the interrupt and RX queue setup on
resume" to work past the controller's first runtime suspend:
https://lore.kernel.org/r/20261203-slim-ngd-resume-irq-v1-1-05a85b6da1fd@gmail.com

From the vendor's kernel, the addresses and interrupts, and the
execution environment:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/sdm630.dtsi#L921-L932
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/drivers/slimbus/slim-msm-ngd.c#L1794
The two pipes are the ones its driver derives from the NGD's status
register, read on the phone:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/drivers/slimbus/slim-msm.c#L886-L887
and
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/drivers/slimbus/slim-msm.c#L946-L948
The BAM's channel and execution-environment counts were read on the
phone.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Changes in v2:
- SoC-specific compatible, qcom,sdm630-slim-ngd, in place of the
  controller's version (Krzysztof)
- Fallback changed to qcom,slim-ngd-v1.5.0, the older version rather
  than the newer one (Sashiko)
- Dropped Konrad's Reviewed-by on 2/2, its compatible having changed
- Link to v1: https://patch.msgid.link/20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com

---
Fabricio Akio (2):
      dt-bindings: slimbus: qcom,slim-ngd: Add the SDM630's controller
      arm64: dts: qcom: sdm630: Add the SLIMbus controller

 .../devicetree/bindings/slimbus/qcom,slim-ngd.yaml | 10 ++++++---
 arch/arm64/boot/dts/qcom/sdm630.dtsi               | 26 ++++++++++++++++++++++
 2 files changed, 33 insertions(+), 3 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261203-sdm630-slimbus-b8c9680100eb

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

