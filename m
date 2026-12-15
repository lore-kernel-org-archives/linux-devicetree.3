Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331415;
	b=kMZDdfm6e5fxHwndhJtuW7qr3FjFHq6pwmTdx/6mLVKEYvVzzIlEiDwanrVw77n6GUkc
	 +deSyHcqnbkBqIlCyeMydmfLCDhDGVK+41XVheWoFUJMoLUkgfUFUfCanXgxR7mQSWMuH
	 SO5iBcRHng4UdAKuLvtX4gscgMm7D/uTBinOItKQoptxQXAv94zKrPpE8LMDqw4ybw4jY
	 OUbGGz9tzl4+y7R9cu7Tzv+sUnEB1C7Y3pnnqEqQ4CMJRieX5VJlTy/VWF7pDUcCfd3iX
	 VjvjN9MYbSFlpMzSIrC0FZOvXOKVZGIHvA3eDzJwCH11Nx9EWkZB+CJw7GyB+BEZVgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=08gcJ/MvSw6Twdmj11Qpg4xh5eV4a3hFbPJdfB7OBjM=;
	b=A9HOd6M3JtTu8oYyJm6PoRm6HDVSTC9GSNFDpTcYf8sejWfwm/qiFfknZwECcvuwDN/g
	 QfbCPhnSYYrQWzXAl3jT02Z1ODJ/B0YYMTm1RXOuxHCyDRsJcYRVWUSgWFh4HL48ECkMI
	 Lv3RlyFSUSx8R1gUZCXJLHoeGi+F02U/6f+gCKqEgmsEpQIX9azPa+3SOUmo09zLZt72w
	 NYyhu7AIglO77mqWs/1q1iMLtb7CXZiqXJym1U9Uy7SDq7z/3WTTnfJYkW1hrVonMdXUz
	 HauCKJMUgHMoMbam1rm7tPOxAW/w+3apRGIOMfSCgffCbnreK1iODGSeUqUy+IPIyLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcNOq27V;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BA3606A33A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BA3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcNOq27V
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so372428f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331414; x=1797936214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=08gcJ/MvSw6Twdmj11Qpg4xh5eV4a3hFbPJdfB7OBjM=;
        b=qcNOq27V+m5Q7GO1PwRPtHmwOiIP2JRSCkvzdcA5gtEUUn8U/7gmN68iUCAwBJqARz
         gfsqhfRS9OezPhjfjZgEajnsuRRDQ5BXEyyjCDwG+5SeEcKLCfOGgKl3p8QfVXsegVrl
         wjsQTcvarHIlBrjTUAnD6YKhBQA1ggtGr+d4R2myKhtNZzh7lMFCpc6hUwL9y8wF5ruC
         Ke7O1Sc4rNeBCgo1BeXM6v8a1Yavw6oHqqb88dL0I2Fq5IqLNyrPResmr+TrfQFw3E03
         hDOZsLX8t+t90eZrPpa2nvdoDca7zqZaxnD7h/wQYO2s/Wh/Mf/r7U5tiIY86Ku+NrJT
         oE5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331414; x=1797936214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08gcJ/MvSw6Twdmj11Qpg4xh5eV4a3hFbPJdfB7OBjM=;
        b=c8/Y+xhEwGKeroRJD0RTw8x20zJH4UNrk2jzaAaGHW9bVUDuebZAj/5brbdVTcZqJ/
         F89XeoQarGRVualPDDjEIO4uCro3oclzxq6LCZ7AmSSLRIRF7dXK/gFGcmKbcetGQGB3
         NS0vAmWS49Ab54R1KVHd6iqGJNn9gJnvZxAWuY1umEkxHsI6yUSo6aFLW+B4DYcvUT16
         xwrCkyVzjC72FP638WsZVhw3XkeTTBSkIeygMx6fiE26WTud9BEG4ZoXgJJHuovX4NxF
         9yNb5vSzsJ3uleybSd7Ta2v3KE12odTsRM+bPUMkbc7AehOEGC6hpkXQrxUD12M4PXUU
         IvWQ==
X-Forwarded-Encrypted: i=1; AL+hErFPSmKPFOqIvTVGn8thJ4ILTBwr0w0SZgoC5aZ4zTTsZTFNlapZHDoGoMOHZadgjPHR2e0jHF5B1rqy@vger.kernel.org
X-Gm-Message-State: AB4q+uEHQVz/oAU48MNYfIhj1WhBTAs/RlYViJkw1GFlBd9mcVVMU6cW
	1uFMA/Kl1cF6UkiA2moymdAEiCaG8PrCWJHb50Dom6qOKkn2OgUo8d4E
X-Gm-Gg: AZFdTZcYxP1vO+YwGcfQubxIMxgRf8D0zJMw4YMrtXo6snQBAHiIHAEpkEPoMvYJpoP
	nri2YIwmSCmV7Igmf10f3KpJXb8U/38L/fe8lcOLf3GiBRSH16YR/JQXXQbPhKxeC8W2v+CNvtp
	flfblUJkF5/s+idqJxwW4DiMq1qdTpXkv6baMIyPPKv+rilTPFTraz4pqx1JGdzQHdpN4HeosDX
	bMqpoMnMuTHs1xYqzeYTYTEap/karF01mzhNH6WGr/Nk1qGkXg+N6rrU6I28ZcVrB/y1XsPpTi9
	izEyNxDMCwxWMt0P+xIzuPTK6V3ajP+TK59Q/PsQG8FsKXvraKT0wTn8Wc3BjYgBL8g5M+hG4/V
	xN+3DT0rHX3nRQFFA2MwpAvKyK3dEH55TEjcRcw/bJKsIR+p9+V/X60L5nXGhmM80umKHnWwg+g
	JAGswH1FeWHJo4v1q3v4WwGmcDiI8fYLGIV5jtCAfpwgr+clbLF0KkttSVma8MXZXlToJM4P6c9
	toLoHaEUbyua7KfztAAliRaIvVwppzokj/lVOe4jsxausj1cRIZfeS7I20ytICg1YzkPyF0JwyA
	qW5BhaQoRf3zgj07IASOEeSUYJk5/C4IKfqlO+gvVB34gkmBctGdQ0bt08x8dqi9FmWLjEkDtgU
	=
X-Received: by 2002:a05:6000:4b12:b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4e9257de7cdmr2932792f8f.41.1797331413432;
        Tue, 15 Dec 2026 02:43:33 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:32 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/15] RK3568 NPU support for the rocket accelerator (RFC v5)
Date: Tue, 15 Dec 2026 11:43:17 +0100
Message-Id: <20261215104332.1959585-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

From: Midgy BALON <midgy971@gmail.com>

RFC v5: RK3568 support for the mainline rocket accel driver, on top of
v7.4-rc4. Tested on a Radxa ROCK 3B (RK3568, 8 GiB) with Mesa Teflon
(gahingwoo's rk356x-teflon branch): conv2d-cal int8 matches CPU with
maxdiff=1 (stable across runs) and MobileNetV1 int8 classifies cat.bmp
with top1 match, maxdiff=1, exact=99.2%.

Patches 1-5 are the generic teardown fixes (also posted separately as
Arun Iyengar's accel/rocket v4 series). 6-8 add the DT nodes, 9-10 are
Jiaxing Hu's two fixes (command-stream scale=1, no probe-time 1 GHz
clock kick) with his Co-developed-by. 11-12 fix the NPU MMU compatible
and power the NPU power domain on ROCK 3B. 13-14 are the 8 GiB fixes
found while testing on the 8 GiB ROCK 3B: the RK3568 NPU AXI master and
MMU page walker are 32-bit, so both GEM pages and IOMMU page tables
must stay below 4 GiB. Patch 15 is Jiaxing Hu's submit error
propagation (from Armbian build PR #11860), kept with him as author;
his rate-change quiesce patch from the same PR targets rocket_devfreq,
which does not exist in the v7.4-rc4 base, so it is not included.

Known issue: a WARN_ON in rk_iommu_domain_free fires from
rocket_postclose when the last file closes with the domain still
attached (harmless, output unaffected).

Tooling disclosure (per Documentation/process/generated-content.rst):
portions of this series authored by the submitter (notably the code and
changelogs of patches 1-8 and 11-14) were drafted with AI assistance
(Mistral Vibe), then reviewed, modified and verified by the author
on a ROCK 3B board as described above; patches 9, 10 and 15
are Jiaxing Hu's own work. All Signed-off-by tags are the human
authors'. Testing: conv2d-cal int8 maxdiff=1 (3/3 runs) and
MobileNetV1 int8 top1 match on the board; series builds clean on
v7.4-rc4 (aarch64).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (14):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching
  accel: rocket: Keep the IOMMU domain attached across jobs
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add
  arm64: dts: rockchip: rk356x: Add the NPU and
  arm64: dts: rockchip: rk3568-rock-3b: Enable the
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Do not kick the RK3568 NPU clock to 1 GHz at probe
  arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the
    NPU MMU
  arm64: dts: rockchip: rk3568-rock-3b: power the NPU power domain
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Use a 32-bit DMA mask for RK3568 v2 IOMMUs

 .../npu/rockchip,rk3588-rknn-core.yaml        | 27 +++++++++-
 .../boot/dts/rockchip/rk3568-rock-3b.dts      | 24 ++++++++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 38 +++++++++++++
 drivers/accel/rocket/rocket_core.c            | 20 ++++++-
 drivers/accel/rocket/rocket_core.h            | 20 +++++++
 drivers/accel/rocket/rocket_device.c          | 16 ++----
 drivers/accel/rocket/rocket_device.h          |  3 +-
 drivers/accel/rocket/rocket_drv.c             | 28 +++++++++-
 drivers/accel/rocket/rocket_gem.c             | 17 ++++++
 drivers/accel/rocket/rocket_job.c             | 53 +++++++++++++++----
 drivers/iommu/rockchip-iommu.c                | 25 +++++++++
 11 files changed, 242 insertions(+), 29 deletions(-)

-- 
2.39.5

