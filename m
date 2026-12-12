Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074092;
	b=C/Ts3tcBc1Qn7VOBz+OHhSl6E6bXDLuMy9X49EAeURt3tZeIkIXq4RkQuN9g5/wr18pC
	 OAk+QZvWfW2x0+297W4OC7ksSbr0Ib1U4iQoLbGAPChXyWIDFCoVpaKc5mHrnbzbJwFkV
	 yBMk+JQJURpZwfx6EhHGhSD3QidG1OVAyhFtPC/9xcF+3+U/dxRIFRBjpkBfGyIhEbdhs
	 RJLOMPb5A2M7t1ULsZIMTslzVN14GdntCES5SqxU9+s40l3Z+5UVmaOokB45yxaG6hRla
	 yqow/tdHJAqYXx+Dm2rTlfig0u75zLlwsdANbrW3sjDBGgNWmN2hNCe0AVvTLDcaZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZsJU6UYvvGYcXrRSx2rsYwVjT1UTn4NdvENrbP1WdEk=;
	b=piMwPgBqFVeDueBVWTIiRztjdPgo7IPbqCZvCwLYl3yB5Ww6pRry7QgX0aN0G0Neq7Z8
	 40P6JzD0fyZKA+d2DX3ts7wzch0fCLPzSW7E32gZ3H7B2DMfS61J0dzG074QXiSuwlDFU
	 1gCNhuIv5AX6tiGqy+qGvym3GFkW2vuJVrxa5KXpcBWRzTg1ZHs1KuVpSgFxs8zeZ9LS5
	 t2E3qG/6MlLS/5ByzNlX4cbUpQpYe8f163TOYfk/DWLFs0XnsodEx5EyEAi9Tw+F4bMd6
	 hNlpDMmp+F8GTK0iL4G9LvN2pVV0/8zqP99YSEBL2hL4QTb9GOg6fGI1Ym3sKd6Gpkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+wHZ3tU;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2035C606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2035C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+wHZ3tU
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1935691a91.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 03:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074091; x=1797678891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsJU6UYvvGYcXrRSx2rsYwVjT1UTn4NdvENrbP1WdEk=;
        b=R+wHZ3tUcx30GYA/yITvvTQk9xgfqGPL6uNB7MX1eWuJmpbyEUVu/DCHxwvj9fWidF
         mvDCYYJTeiLMNTsHBKHQMfGRaZOBQdV2/UlOMhZ+C6AEHMeEAk7C/tatIbSBOjxoFeeU
         dNF9UcseoJyKpYLFKX21v13cwJqrD0fgxM3AeQbyPCw2sWRyqjgXlh2MXHy95sM3sy3D
         1kCOCXsgiKfE3MoX7EQ9vTagp8ecPJ77R4wXKkLvED+QMis9+wIX9FKSZK8Ldp6GIvck
         8e3cfMLPRc8rbwp+RmWZtjWZyB33qjIvt7OD8nXgyJqn5JSwe7ooMq+rBpbTtGhnOlHJ
         pSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074091; x=1797678891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsJU6UYvvGYcXrRSx2rsYwVjT1UTn4NdvENrbP1WdEk=;
        b=dlGSKbVBEN4P2W14EfhchhVBsVOkgSQdlCGNkSdsl4Nub4ECqLD+qS1wsFdeh0A7/w
         6O1NqvKfEC1D345qH6215KCIC5I9uYb1ECWms8o5M2iaEQUA+ebrzNLP8tp1VNiOsrvD
         rUE/K/AuhgTvu8hw9r24L/Al+qKnm72/mmryfVaTKQixA07GhiA/S26WvbDgOLYqRF7J
         ZaYiHtNffwHBjLziRJzMF3q0JKSCDqJLzx5im0QifDIaCWLqbckObAICZ2dcJb55QlAC
         JCy8CCd5+juQ7U08ZW4EGCQXHJDseuAD/llSk0d3wggoEhcb0WpEKXwur3GGXGRJB2Wo
         vIow==
X-Forwarded-Encrypted: i=1; AL+hErH7+dm6K3ORYSM7k6ju2GYr/N9zJt+I6EDQeLrRDU8GwmLAAw7RXC2mKgrofZB2+hpqrPJCNp5VW2j2@vger.kernel.org
X-Gm-Message-State: AB4q+uFUjWRDEwowE5Pk5l4I7rZK+7TFlyI9eUB5SAC+A2BQUcCuMU0n
	dPp4PaZgIv9nVJLDet1O1KcQKegijz2mSXejnzszWeeEaXM9IDN42N77
X-Gm-Gg: AZFdTZdfKOJCJB4u/5urK6rbUMxdve+GkKS6bMN0MRlAuMqX184aQ+yXBPlt6gbO5kb
	5uuqYozCF2qVKtQjqYrll8x4cxirgBa2h7KUMVj1sh71VSpBfojUo8MotkV5ZsJlrc5ZSiAjSfD
	IdrS3u+7dDo2kzOU/9xLyqhu1Evibzt+pYd05fV+PD3GQPA4NmfTOKBb3KizKFnTE+x7IV6/V1P
	Gr0ZVmkoTy5elLr99s8ZgEILyN7LMPRm5FVbeyYli0oXQZPp7lJXPmayNUi9Rgp5DEDEK6gj53x
	LYZK9V45KJ3nteHf6pgtSguYprgx3C7YivLzTrQhlTlUkTmMiwGuJWcpCN7AGdGilYwqN+EeBFc
	N0D61FyKc0guSaESDyfq8nb3x4V9pdpKKnO+6hshB68dPS2cOVQ0E2/XUHIoN89moYXQ69A5VOl
	+x3nsGECVff4HSCc6psUrvHiSLE+IHNwPt0NG6C5c2/OzxZBRLvcItt7hyXGsPefxQ7rElxiHFw
	Te0yPqGgY5x+3sTJnOh8WPV5LvScnBD+a9sM2vcM2kjk7vHhfH3XJmaRfiYWGZoEdvRc5k43CDI
	XiQzY1oaGHkK5WAZZetJNE/SxeTyb80TgSO96zyccIVgZ2PsFLYBHMVWzY3x
X-Received: by 2002:a17:90b:3f8d:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b8dd738941mr907972a91.7.1797074091406;
        Sat, 12 Dec 2026 03:14:51 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:fc86:6903:8c67:e17b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm8122991a91.0.2026.12.12.03.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:14:51 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: kuldeep.singh@oss.qualcomm.com
Cc: neeraj.soni@oss.qualcomm.com,
	andersson@kernel.org,
	konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sophon@radxa.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC
Date: Sat, 12 Dec 2026 20:14:36 +0900
Message-ID: <20261212111436.1509928-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260707-ice_emmc_support-v9-1-701c86f3c25b@oss.qualcomm.com>
References: <20260707-ice_emmc_support-v9-1-701c86f3c25b@oss.qualcomm.com>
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

I am running LibreELEC on the Radxa Dragon Q6A (QCS6490). I am reporting
an issue that has arisen on the Q6A following the commit 2cbc3fca923e
("arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC")
that enabled sdhc_ice by default.

Issue:
With the device tree (DT) left as-is (i.e., with sdhc_ice enabled) and
the kernel configured with BLK_INLINE_ENCRYPTION=y and MMC_CRYPTO=y, the 
system resets during the boot process without any output, and then 
enters a continuous reset loop. No eMMC module is inserted.

Observations:
I have confirmed that the ICE probe completes successfully:
  qcom-ice 7c8000.crypto: Found QC Inline Crypto Engine (ICE) v3.2.0
  qcom-ice 7c8000.crypto: QC Hardware Key Manager (HWKM) version v1
  qcom-ice 7c8000.crypto: A supported HWKM is not present. Supporting raw keys only.

Subsequently, the system resets when the deferred probe process resumes
(occurring before the sdhci_msm entry for 7c4000.mmc appears).
This was verified via UART with the keep_bootcon parameter enabled.

Environment:
The kernel 7.4-rc6 with https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/
patch series; boot firmware is the Radxa WP version
(BOOT.MXF.1.0.1-00549-KODIAKWP-1).

Workaround:
In LibreELEC, the issue was avoided by disabling sdhc_ice in the Q6A
device tree (with MMC_CRYPTO also set to off).

The problem was investigated with the help of Claude (AI).
