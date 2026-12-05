Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442915;
	b=kGo5ZhdMpKUaKMTT0rLI17HHWYh68z/R6cfAAb9htK/3J6ZusI5DGdKKIrEGNAJ3Sjyk
	 qVejwmTSD8c7fXqZBSbcpUi66H5RArrg55XWQ5NgYSX73fbM/4M5oF7Vw+H1t8UihO0Hq
	 /VhPUrl0kRT/fT62G+i1EdOoxHADFhUfvpBRSneeQEkEs6AzgY1qH4QuIKNh1cGAIZ+sP
	 03c65Q0gflyT83ow1CQpZWdSgawoEZBcXkUe5X+eAk31NUoePkCr4mqQK8SJzLB5vBCL2
	 mfAuQ6b71ZxO8POlnPCWbFqHB8B9zfpKDnxfhnWxg+d4AbZkAMyNHvMm0VTYw26LQnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442915;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=R5Nir8SQESSZyv58B7AIPSJJbmD0nIWNHx4gZ2uqDnE=;
	b=r6Z5+i4b9XRVSmaQAunuHe0+pd2NfvnEkElq/ttCZcFvLoITCRJY7Z8gcVqjpxFVyKlI
	 fn2i7qU4j5le/j9+MDLRoUhHBn5YwuDkZxbfYrkdPgfSvaRiCuBEDJ1Tjc9ViqebAtGMt
	 51fDahR5SM92L4UmiYI40vhkEixoUNnVkfedfTF1UNbGTSmr2AmW2W33iwP7/bZwu0QYd
	 oKELfVmb9HK0TolnMOXI3hnDNrVE6+G+6vSRUF0XEYFGh3enhQdzzHdwJVWAbnkO5lyAh
	 krqu9nRx6ywrTQZBAHNNlzUMhgr8ZBLrISduKLDiBHHiHfNGkVdSfRA2vlmfycAba8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="XG/oe0CO";
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15F2606A33B
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 03:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C15F2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XG/oe0CO
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1124232a91.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 19:55:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442914; x=1797047714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R5Nir8SQESSZyv58B7AIPSJJbmD0nIWNHx4gZ2uqDnE=;
        b=q+uqg5lKVYar9ighLpvAp3WkwrSvQ/rX29eijTK5lAZqGrbif7XaqiDm4WgfYIa/gT
         LTeAHVsTwGEC894GxSzwU6EW/nJZyuRffEZXOYZwd+Tl+hJFxO6kX9vaorFa/u2MBDcn
         Fv4VNSysZ05qcGGb2zhQl9hZvmRzoWkIyxhvZPb2ZAf3mlG/41hG9aimQZ18imT83/ET
         DBazgKPIaC9NFQoVocGPWxeIKwNpZUg1AHScyJVH1RZW2HMebbJJyF8gzfzHVuq5LVep
         4WwvuinaDuAC92bjv3K8gIjcQXwj9kKZTy6jfMQvggKTtHa/Dse2OyhQG93Gatj+9GU7
         wC4g==
X-Forwarded-Encrypted: i=1; AL+hErEjxTAbS+Dmfzz6mEYhY52O1i/B06TuKvUxTehtHhDVZuoruI6CeYYhHDecgxLsP+/mDuZp8oeTwyh9@vger.kernel.org
X-Gm-Message-State: AB4q+uGP+xhOkipMFzosCKKowLhJpMWbsXzyCi1yv4JbyfbvorhutCtg
	M2VU3cOZkhJG2h0ziw82XYsCRwAv4nul1LzjtU2ZyS2dQsp6QpoCTyEL0jyz+uqvojd/je1qdof
	+/pCRKg8A5a2LuOht1gec9ONnMtQ3DQsLt7F1GH4u+XEcrZqK3G7zj5d36AQdwNemLiW0YLRo0l
	adA3JdGqFTWjMXxuhac4CR9B1UE3j/GcyiSxKY0P4xiqZCzXaRdfZ0laL2tjTX7MCz1quSFztUm
	7A7LRon3O3+GRcwKF1whw==
X-Gm-Gg: AZFdTZd0xNHR+3cNIRc3rA2yY6HZ/tnq/aep8FmLiG6zzC+xtR843JFmVvWoLRJLLqV
	5MkuZDBvcRceBelifK/z8a+lYCo0UbYv3ZNAnVHxwJ/PUV1YtD+2SqjtaX9nTv5JAZPrtI5VE/q
	Ma0+UHXcQnMX16uJ3ACNML3Ror1LeMxzL8jsbD7KKAIKcXzOGqkqNm5ZiytJ2Rjw5fc4EloPnkJ
	YVZMwmU2TqIMCz9TU6EqKFM+HTTMl8w/6vsdF07RUNHg8XX8Dp742a45zfa+5W7TgxIOxJnuPYy
	IUxmEnLaOoSAwADJd5VQo2CG9hArA+mb7srWoZtMqI+1qaejLFddc2Y14eS18FxFm6vDX6egkjX
	EN0YKgSQbtuYxjOUbrLwARakgy/aBfZ7YfczxwT4GOCsDx2ESWI43W5mPYlXHC3bxGS2iEeUMiz
	stuRgM2Fzt+Q2seoLMEqRUxL30JkWch6imKCtqcxqz
X-Received: by 2002:a17:90b:224e:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b5e063ee1amr3636590a91.19.1796442913965;
        Fri, 04 Dec 2026 19:55:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7629112sm5072273a91.2.2026.12.04.19.55.12
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:55:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dfc28e5aso16309986d6.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 19:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796442911; x=1797047711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5Nir8SQESSZyv58B7AIPSJJbmD0nIWNHx4gZ2uqDnE=;
        b=XG/oe0COIxUeOrwLi7ghvsheiAFKWsEsehjlePh1zHbRHXbCWPyFk5w1Le5XrNXMMS
         y8qX2sbt+h4n7sJZZhsHRlYD+jdKlR2kWu+XMO7Ws2q9XpjW4wofVtGm6ElmbJTCXlR+
         f9yPis6wRa+axmxSeljYXK/c7mPYBQ5hnCv64=
X-Forwarded-Encrypted: i=1; AL+hErFYgtIL0MwHhNOAfE6rH3Thn/tWEj/NN6qms8eUbysrVxe64c/NpMvdzE88dpZfGmbma2xxbVLL9Bet@vger.kernel.org
X-Received: by 2002:a05:6214:c85:b0:91e:9699:5f05 with SMTP id 6a1803df08f44-921e2465020mr68044496d6.31.1796442911420;
        Fri, 04 Dec 2026 19:55:11 -0800 (PST)
X-Received: by 2002:a05:6214:c85:b0:91e:9699:5f05 with SMTP id 6a1803df08f44-921e2465020mr68044296d6.31.1796442910966;
        Fri, 04 Dec 2026 19:55:10 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a495bsm37954256d6.34.2026.12.04.19.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:55:10 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on BCM4908
Date: Fri,  4 Dec 2026 19:55:08 -0800
Message-ID: <20261205035508.415306-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202100006.157858-2-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com> <20261202100006.157858-2-kudzo51@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Wed,  2 Dec 2026 11:00:05 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> Add the TP-Link Archer AX6000 v1, a router based on the BCM4908.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian
