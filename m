Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376082;
	b=eJOwRDI27go8OtD/3Cgsvp7cKbUybu4GMRBVJ1jJHpj8m3J3bXx8Yupw2McSKC9hUTgh
	 GVepdoMkzSS6qQP8Utypfdg4k3VdU/rnjkwbDUwSVEVHwUjfWJTSx50ZPD/WjSn8/4wQ9
	 qLrA03mpFrThYlQz6urHrZ0N+kuVAfltBIrr/m5Z3NkhSqaHpdSQnFlQiDZ7WrtOptqiw
	 cGrh5sBTeE0bPPO7Uc3jmlBFIVU2U/kySOzUKiQdvjLszSCFrXnON1IQrHGnFR80OImeu
	 FHRfNsiElTWiE8oxTogltEdotNCoV9ktWia8/Jo+u6+CP/PY083TgQOVrHvepRoRVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ld5WiVgUbpEOLTHRAyWt8/gjqN97oAEj8s9DTk2AHdA=;
	b=wIyxd9fBw9cdtCm2grAI4+ZFsiIzB/9FuULJlAZVjHsuyA/0GHXIS7nTnlxkV1Wnvidi
	 D3EbTR0CUPYyMMHVmvJHPUeYv8fYmczEZ3rq1PhCMN376nZ6S3J3xQ1znMVOqBiQ5fLYd
	 xCzTjbbQtVHfMWuQdQF8QAkc2MchxdnC1cL8RePJODy6pthTjqUb+ufS/rfmHR5V6v9pZ
	 nLpYgr0GE7AbuWHj1Q8T19xaSpoIB+zfdRFpHSA3DDldZRCu1GbRxlM92VvjXVVmNOI/w
	 8MvFbxe+snqWmkAh+9PnY6rqzvrDvUJjTBafGpD1NAmoatkZZjXnR2nUL38dks04EWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Diy8JUaT;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD63606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 12:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Diy8JUaT
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38abd922fc3so6998777eec.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 04:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376081; x=1798980881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld5WiVgUbpEOLTHRAyWt8/gjqN97oAEj8s9DTk2AHdA=;
        b=Diy8JUaT9DdGP/n92bFLFs9Ad6vSnAR5k2TUPfttSrdzSynA76csK+qaGA/33piJ9r
         v8iW3Bhd5FwLJfWhtvmE8suSNbArQnoqrKW36mfS0OclqaKB3cm2NcqfEHkWRpPGhsz+
         Z9jAiZB0SPHK+8ihpc2r7RcKVXmaOYqocOAusZ01YCDkiOsMvm7xeQPXPbFZZHihS/9a
         Zmq7kDuWD9pmhX0OruLsqzH60E32eCze6aV4pul/UCYp56g0z5ERVXx/UX8hXSDDvuQz
         E8BEXyADanxAMS/nAv++PeA/5Rs0Klwek0oembWJTJUYkiVOVN2egMGKd6Pn+O26I6Th
         3FBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376081; x=1798980881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ld5WiVgUbpEOLTHRAyWt8/gjqN97oAEj8s9DTk2AHdA=;
        b=c+Jca3o1Kj4axWeZg9axVp8q7cOz0WTndJe0yl5mGHGnabK4oNnz4uMiqiGeBjz44Z
         9Mhd6F+tXWuxaSNzUnMPgl2hU3W3SQtk+U2NUvy0k+Yh3Qyi5jvkHyTOphGJSlCYKWmM
         En7OMG9lManTUUyBFfA7KBKQyRL/to1fk2flu0wKs6iNIHQXiQzMaCcBa856zUx2s3R7
         Fbf8AmM9gchFq4HMF+RvnJmgUXQVm1R10kaabH5eQIfgF8vmNcGaViSN0BNQ7u4yRsep
         5nFUxfsTGgVJaQGD5oXNh+nW5AfoFpZY3iTvztWHps2OPlht7sbx0XlNHSBVofrDWHcG
         qWVA==
X-Forwarded-Encrypted: i=1; AL+hErHjbzQlYxsb4w1Re9SF0/IpXfbwL973vgPy9rLQKXJdtKH/Cp0ycc4EzBfr2yhP/YY20J4o8BqjkyMC@vger.kernel.org
X-Gm-Message-State: AB4q+uGHxUGCqW3igFKGmM8QHZmdAV2vg95KJo4E2hZ0S+pDSUgiG2PU
	aHjk/ICPFc+7I1Oxhq5/iXj4uwetLP9KvfBJBL/24VnQJhhRvUEYSZHx
X-Gm-Gg: AZFdTZdaBKGMG7nCt9TcSR1EEcJg6UfsN2bdBpZzl34tvhWzynUqC285lnVHuyxbYKa
	AQg2kFIsope+pURFeXRHcjLSMYaqA+2OwaSsU6DPfBZb9FzSAAPik8CaTUJa9vzncnEgZFKzZtC
	sib1Mm1VP4ArrpFGk1F/4I+kxe1cWUA4gi38SVhYEg4YIogAiHSmbl4cEtk4UAhMfFYPqNn/Ua+
	TRKrqnBZdCCCS8F1/NL15xDbwTm44oX32Iia4i3Uq+Sqh/9iIzl4Ws1MqLX3tTDbUJqZuFjjju2
	t34HcsBoU9XOV5aUvNpJhN2j6vIY7FZcFnHRxF/hdcuArD6m6gsPryrYEUT1BJCNJRfqidWSWbd
	mHzm0fc5ug8hUWLdw1pShHjTVida+e3y/cR+qcGNPsMPqhFcyZ8AZFoJafO8pxx5o/5NL/13zVS
	hQGtRGq8KcoyCHwqz4roo8Rt6cpziSdZ+GxiygBj/LjAw/ER237tpn3KCyJKPXKN6JZGJWHJiuT
	NikXR/k4phzdc3CcYn4yFJln4nVrhKYxAHU2ixjisvKk3aS144H4cxTmd1uRnFfxgGiYAwBrdqn
	WCL8ysvNDKB58bixnliy17PJhCCw4hyUoX9aoye6nDIYrZXzq/wWGQxeuppdjCw6Fkruba2lu5Y
	wdGEGhqqSoD4l+yubPwRm0SzxadLXtMc6le3CONzW9moBJAtVtJNWNg2Prb7/0ek/1C5uVfpBrH
	kHRmDFrElluEYVLr4lA7erhPIwjUpnz24=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2963:b845 with SMTP id 5a478bee46e88-38d2963bdafmr8295158eec.31.1798376080535;
        Sun, 27 Dec 2026 04:54:40 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:40 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] arm64: dts: qcom: Add HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:28 +0530
Message-ID: <20261227125433.396-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

This adds the HP OmniBook 5 Laptop 16-bf1xxx, a 16" laptop with the
Snapdragon X2 Elite X2E84100 (Mahua).

Tested on next-20261221 with [1] and [2]: it boots to the desktop with
the panel, GPU, keyboard, touchpad, lid switch, battery, Wi-Fi, NVMe,
camera, speakers and microphones, and with USB storage on the USB-A
port and behind a hub on both USB-C ports. Touch input, plugging the
charger and suspend (s2idle) were tested on a 7.4-based Qualcomm
integration kernel with the same nodes for these parts, not on linux-next.
The version that ran on linux-next still had wakeup-event-action on the
lid switch and qcom,uefi-rtc-info on the RTC; both are gone since.

Runtime dependencies, none of them needed to build:
- The panel runs at 2 lanes and 2.7 Gb/s and stays dark without the eDP
  PHY update [1].
- Lid events need the PDC mapping fix [2].
- DisplayPort over USB-C needs the DP PHY series [3]. Without it the link
  trains, but the monitor shows no picture. I have not tested linux-next
  with it.

Known problem: on linux-next, a full-speed USB device plugged directly
into a port does not enumerate. It works behind a hub, and directly on the
integration kernel, so this looks like the PHY or repeater drivers and
not the device tree.

Not described yet: the embedded controller (driver under review [4]),
Bluetooth, the headset jack and the video codec. The RTC is described, but
HP's firmware provides no variable for its offset, so it does not keep the
time.

The panel binding in patch 3 is for the display maintainers.

This series was written with the help of an AI coding assistant,
from the laptop's ACPI tables and Windows drivers. I reviewed it and
tested it on the laptop.

[1] https://lore.kernel.org/r/20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com
[3] https://lore.kernel.org/r/20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com
[4] https://lore.kernel.org/r/20261216215233.1962-1-theflyingrahul@gmail.com

Rahul Pon (4):
  dt-bindings: arm: qcom: Add HP OmniBook 5 16
  firmware: qcom: scm: Allow QSEECOM on HP OmniBook 5 16
  dt-bindings: display: panel: samsung,atna33xc20: Document ATNA60KJ02
  arm64: dts: qcom: Add HP OmniBook 5 16

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../display/panel/samsung,atna33xc20.yaml     |   2 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts   | 609 ++++++++++++++++++
 drivers/firmware/qcom/qcom_scm.c              |   1 +
 5 files changed, 614 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
prerequisite-patch-id: ece1045d15b14976b5969e11fca4b4d0d15b95e0
prerequisite-patch-id: 52091e5667909d30bd861a83f75782cf8fbb4ef6
prerequisite-patch-id: aad106ef5434bb75f4489379406f735c7399880c
-- 
2.53.0

