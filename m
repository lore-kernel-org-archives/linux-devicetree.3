Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416500;
	b=S3wIXgP1k/DSr9venx3wMlx11flVgFRDrbaEwElW0ni1EIxXWcX+RMSi9+hzmVJ7inj+
	 BUZwj0pBWGiUm+2OZOM6rqao3WsnK0jEeDu6T+xID34PnxpFYgim68zHLp3LMHm9VUi9d
	 tKVTXFUdKFGbOpKmsC+CEig3zRRFTNfR0I0NzkfM9CGlHuKpRPar+t9z+iGoRm4+RZw7x
	 cBqlmLRPvzt4mqc5nhEthomHJ420wtW6PD9ndsZ+PacoQ5+rhGHtzQxObjC5XweOinawz
	 01CHtx1uci2o3+vb5M+a6Dp+LgVRHseLQMUt2WOvRZyqjH7fPv2NKS8h2hxM1/rvL4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
	b=wVCmILLNm/6jMRzCzfJPEI4+LZVBrvSw63WfK2HSYzEutiN8PDrFQQL9Hc3R2OBZeTty
	 ft1+OosTPvKn7bezTEr0ACeUL72M0xPaah9If24lt4RrJY5Mk2q6gJ0nUsNaEkcR+RQck
	 dELpuXyto5GFrzwaupRiVKFCTzxYK3uK5BWuWt8Hx59ApF+FschO3o79EEiDsXxI9zt7v
	 tvcTifgiTPjvAsWp350Z2Wrs4HL7mDiyjhiR8JuH7zd9rXLHkJNccTUYnPMwyPk/fw5Xs
	 /zn98h0vL6x6y+/t7kGgindSofa04QpxPFiwViRX0OePeA4cuDPM7n1C42CVbimXVhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQWFrbW4;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191A1606A332
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 20:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 191A1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQWFrbW4
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so753876a91.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 12:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416499; x=1797021299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
        b=SQWFrbW4tM3YfJEaFu7j3aMsUHUAO5vevqGyZpeSysV8b25BML930kgvk31DmSeNIA
         pr8QJW9IHdZnOEt8QmDAG6gHzIygu5PgQpA58SOG0CetXUPC4d6O1UMHJbyM25Th7g7V
         Nw6h0WvNYsR2uMQtmDX1m0TcnNVVKhi4OYl+7onDZxNskpZrsDfOT/NOorEppkJb8x5Z
         /WBiC8oWds65UM0CYGb8ERPN+3Xfapjd03EqEqjPvTB/5qtorf0miNvZfK7rHIMhX55K
         myh0jIweUheIC2o40va7vXyYt+qWmCKYT0Xee1hnNcAEsC3z9A8AIshpGUftkYy+a6Ij
         h/5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416499; x=1797021299;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
        b=F06lGAGgt2UpajOeM+AJBsjrapbsDPnnz5Y0LJQBZtcRnidKV0eNEHhH0yBX4Pj0Cq
         0Qgqj7fuDgG1APFJo2eKZbd5Jw4eMYrxw69kmXPdh4rt0TDaj/lQQ/70zWUZPwt9NH4k
         FnwCcYtRw4/eI9nbE44yc8Fx/AEbYULsPEM8ozRPV+4MO1S2cL1zjuuO6EPzcuZbSPBA
         B6dudkg9lqTT5t3X3+hTNDfxVNyAPWaQfBvyraiVXSWa6jnDzGTXlYv1z7A97rM2UWVx
         wYccMeofmDF4YGUPqry4aRXlSM+OY+Si9U5GcREcV0ijqR3x3aNuGqb1+hQQci0MguAE
         nmdA==
X-Forwarded-Encrypted: i=1; AL+hErE0ovsoWA0O+HX7MaK9z4SSi1gP/oz9PIXvkRDsguk2pDHJZxe2S/ySm4HrM3nkirs3ZQVU8irm9SO0@vger.kernel.org
X-Gm-Message-State: AB4q+uFpM5SWWChTyZdku90x/P1jaxLTIp/otiYg16FonyzyiiWHCmdR
	Hss3kzJfr0uUu2l8AxCZ2zCmcYwaDaYgck9yGik16MYNdbhb2efQzq2G
X-Gm-Gg: AZFdTZcsskN7QSew37vop7ts9srIPl8nqO3zstJTwRE9IEu3xH3qysM6CsQfv5JW9U5
	4ipWk8zUjs31QzNLRqRrTrlcQmasplKmKZTH10WCYUrWkyXYTOSu7cSgob2u6gDiulBAT2oW88a
	jdaJX+bTVwBgxm0ErjhViWdn33ad7RTp3+01+r7oRzOPB0NrM7GzJYTFgYXkXxjiCGvTh+EsJVk
	3+uAzwGzPWO2rM9TX3OkAOybgPotzP+q+HpcsaTLaI0ljQJ2ULAw7G5ZhYC8LgVbjry3xk0k+8T
	jjGPV0D9J2XBS8kOwtIXkD3OykQAKzOfbOyQCSRUyfWZ0EeI8J4aGheQC2P7RbXj0+5xBYCkccG
	EMf3jKmMTr0taAKf77K3oG1/yxffS+ARjRK0mLAjSz6eZL33qF1RTJ/X1pySxyX5T9/EmvmoWD6
	/jQjTe38NL8dsYfdiSv1DsUvVFuggO3gh02IGpEJwKI9oC3ToiWUat8vHQeZ8T/imYQxtpK44lc
	Id15CWWpJQUgaIRi8TENWqdIgYF3vOZjzDmQtlKWA1wtR9qqTNKv/JSw99G1CV18XK7oAeerZC0
	4n/SrjSkcgZ6GQ6Iyb2D3Gth8Hf5X/wHWRe7
X-Received: by 2002:a17:90b:5292:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b5e0622d37mr2306964a91.35.1796416499156;
        Fri, 04 Dec 2026 12:34:59 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm5323987a91.6.2026.12.04.12.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:34:58 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	robh@kernel.org,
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
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
Date: Sat,  5 Dec 2026 05:34:54 +0900
Message-ID: <20261204203455.16-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
References: <20261203145953.1889-1-26rote@gmail.com> <20261203145953.1889-2-26rote@gmail.com> <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 05:12:50PM +0000, Suzuki K Poulose wrote:
> Do we need such DT bindings changes ? This is indeed a documented
> property for AMBA (arm,primecell) and is used by the AMBA bus driver
> alone. What is the recommendation ?

Hi Suzuki,

Not anymore. v2 marks the node status = "fail" instead, as shikra.dtsi
does for its DCC TPDM, so this patch is dropped:
https://lore.kernel.org/all/20261204202341.1456-1-26rote@gmail.com/

Thanks,
Joonhoe Kim

(Resent with the original Cc list; my first copy went to Suzuki only by
mistake. Sorry for the duplicate.)
