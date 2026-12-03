Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310002;
	b=VouR8MI2B/8X9dEtwesxFtIMorNm/XKZltk5USZEC20RIMTWmb+7psxc+D1gpppUcdCX
	 iqBUtllNnWubMT2fbrkCs6GSi5dY04htztWlXLprTRUv18xk+FzZq0v6GdH7L+QbFdUE/
	 bPiarjoi8x1T+CLarbelN7fuz30ssigqWwcBfm2N+Q7UQ/wxSKzu3611fveE0UctFbSO8
	 3Gx814Ag7wcYljE4YRc306FiOf4Of7U/ppwZMP02a53MBf4fkr6xxPcrZb9s0Yi4KKFuF
	 qM1cIeHRsvDx+GPyK673aNf0ha6q76tqgy9BpzcCpKNh6I3vy6BtsqUgWOIm2k4wP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KHqdont1seoczR4Qixhc0RDzUKSx7NwJCu5TipI6VhA=;
	b=kE2O8KxEZ8bEA18BeaDrkhKjMyFluns5QZ6qXATWGLjTyrFL1RMwScOgpVVLD1fTlO40
	 29svO5wT3zSeZLAJ8wWNWFmkq1na+vw44R4j3ChBTwlR79Rycx93FuyB2gJCI67mVrUve
	 FFpfovEBxmefhR9X2Mk1PL0FJk/415cczwSOSk5PQKbpL9CeHiw2wlEFlhM9NwLQ3GCy3
	 pZeeE7D50HqjfrmTmXBkLSTQMAo+sF5YsahH6qj2pBtGOyWPQJA5YfDf9BXJ3Bx74YFAY
	 uGCDTOoc4WtUWC0CwKT9WOrTFDoaNAQCEKi4l5pyRPCxBm0DiLIBLi3Iv56KOE2OsjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m675/wXq";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CB2606B38B
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CB2606B38B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m675/wXq
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so499305a12.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310001; x=1796914801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KHqdont1seoczR4Qixhc0RDzUKSx7NwJCu5TipI6VhA=;
        b=m675/wXq8DDb1k32NxPJ7oU4faziAzKwb+mun8gfwlH10f0T9ipzPQN+opBJmvXHtT
         6d6213bsS1ZqcAFOZSW35Kw0MKQH13oYu9WsnnTD8DyMqFcMYIdm6iiTkIG65r+CYfdb
         IaFIcBM+0aAz1V0zZYMS1wzIUGJCG/4Jcopczv7UtmlYZwGh6D4EptGtN1ENETGGdiqD
         vEhRpvb86FLiNFYlhNLm1eLyRgGn2C2O3lVUSoV23OgrSGRUsXVVlMz2bAgwjIONy1a6
         4m9D+1lvctdaVBodsB3NylV9YwN04NxKnN3PH2EnBSQfDcu7BW7m1BBjJhAw2htMtZ9P
         4VMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310001; x=1796914801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KHqdont1seoczR4Qixhc0RDzUKSx7NwJCu5TipI6VhA=;
        b=Wa0gjdhLDL848cd9DbKWivmA38Egp4uT+GMyphsXWu3NGg0PHflCT8Cnv4HV7uPD7d
         LndQ0VDvYfoO5DXCmMtbsJXSVzGcOGZudU9Ngqbnfw61B3ETA1EyVTxip9CCI3LwI3Tn
         ZuBkhov/3P3+VbzJKEhVwUKoZdRbIh2dXgimy6+oG4UiAjnOKWv//JfCd43RbodyKhDs
         NuTkiph1YQEhCyUvK63Hmy6EYrteCgrUVlxa9LGtP+nVuJGm/q+rCdC4zSfnYHJ9Ob1a
         LDUj1cK4fUg5Dao06vcxdJP4svJ8LfhlCUfVCIorVmEMBDcjdRNje+zvtFtjU4DSFv5W
         StGA==
X-Forwarded-Encrypted: i=1; AL+hErG7zPOgRj9BN+xK/nBhSg2CkFo4qGkJbU99NBUAaG8G70c3dbZxovMSAhF/tGro8A35EKFH41T7s6aS@vger.kernel.org
X-Gm-Message-State: APuU4Z8weqsTXlP7CmQ2eyKAlzRghEC9GA36s4fGEcEbLA72/nMiXnKA
	8h51QwJ8GPJBXzQYECkRnnQLB3Ts5jF5UH2rjzlMgpo1MPaoc7dS+7av
X-Gm-Gg: AZFdTZccMVdQuCKw3B83YvuxrjE7gAtrqFuLircAJMsN8A17wmdOOBwjmKN2JobZ5eX
	gi1Uk/Ocx4534FvocvemcGM8tJ4oxcKG5NT5vcGbkYR21aHeUdz/MuBoeqBBEIAyAltOoLmLyFX
	cihlxvSJqAjkSyRULHx4Nx4owQs0LPyzG0Su1xdjnne9BZUEOHgEvROx4n+X8K50zVh2cvGsEEJ
	GhhJhXCDKYX5WTDbuHrYxPiNVjB+zgM4tHy6YK4bkIHZF2SopdDsRbPNjN4rDaU5W/Km8XFcZlf
	3Z8YSWtXeS9K1EQZ2rQUPjEn9xS1N2oT7NOjCh2Suw9o4bgn97Hq4zt7/DfC+gI6HUBwbALwJrG
	4+JAqMUwAxCe+sOe53DGK9kp7Zcce2qzCSIR0pgcfpF0VtIuf7zewMVbPaQlitriWUAZjZd7clr
	nRuowK1F0f+GXI8lzBZ9wEQI4dbD9dfgOkGr2VeSdFbAVtnx+jciqbN/scqjRUqYjc4S9GPLX8P
	p0yokHk5zMHMEwygPJAIC1wpMvo/7rTx7stXn8TKO7NHAfv2yP3qWyPSG9FzVEDTRX94hk5f0F6
	z/aOzqUYvC05gN4ogtVQEKfsbKPQ4ABCBkGqT6D3G8nWNsFvvRjnae22YQ==
X-Received: by 2002:a17:90b:2e8d:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b5cb5f62d4mr1409743a91.4.1796310000643;
        Thu, 03 Dec 2026 07:00:00 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.06.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:00 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Set the peripheral ID of the Kaanapali DCC TPDM
Date: Thu,  3 Dec 2026 23:59:51 +0900
Message-ID: <20261203145953.1889-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

On the Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with recent vendor
firmware, the kernel hangs early in boot when the AMBA bus reads the
CoreSight ID registers of the DCC TPDM at 0x10003000. The vendor
devicetree sets arm,primecell-periphid on this node; patch 2 does the
same, and patch 1 allows the property in the TPDM binding.

Patch 1 can go through the CoreSight tree and patch 2 through the
Qualcomm tree; patch 2 needs patch 1 for dtbs_check. The series is
based on next-20261202, since the TPDM node was added by f73959d86c15
and is not in a release yet.

With the vendor value the upstream TPDM driver no longer binds to this
TPDM. If you would prefer 0x001f0e00, or disabling the node instead, I
can ask the users with that firmware to test it.

The board devicetree for this tablet is not upstream yet. The change
goes into kaanapali.dtsi because the vendor sets the property in its
SoC devicetree, for all boards.

On this tablet with firmware 18.0.12.104, where the read works, the
board boots with this change and the TPDM reports the fixed ID. Users
with firmware 18.0.12.187 (global) and ZUXOS 2.0.12.043 (China)
reported that the same change fixes the boot.

Joonhoe Kim (2):
  dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
  arm64: dts: qcom: kaanapali: Set the peripheral ID of the DCC TPDM

 .../devicetree/bindings/arm/qcom,coresight-tpdm.yaml          | 4 ++++
 arch/arm64/boot/dts/qcom/kaanapali.dtsi                       | 1 +
 2 files changed, 5 insertions(+)


base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.53.0

