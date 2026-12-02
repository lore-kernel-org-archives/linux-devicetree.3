Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187671;
	b=ZU3d9ANx522t9eG4x4mHnh+2RlV7/dGUQfHqSvVj+n9+xUscxo8b/4wbeYtq7eqsaa5s
	 s9fGH9lhSwkIUlIhu4ioDf1URXLZ2f1mmqPUzFiMG/tAIGwn0TBOz39VZn5OY9gr69lep
	 JzlY0+h1S5yNIBpoQTOHa2BQh/a6WR3lOjIlfJXlVCjEYIkXdM4QLEAeg1TvkzucLVIvQ
	 8oz4uyJWwIyzys1XwUQPbGKxkjwhTH+xfI0dyWBabmdbWWSnhDBdqmGnWzVZ92siGjyrv
	 twTNkq4KtAHR6RXpoxFwMRoUfxDZY5g011ia5VcbgihZ9cN2Ka6ellG7UckPM0iHSbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187671;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=hcHaVKUmFkNjxG7yv3Jm795joibtOJooW0ah0fhLXfk=;
	b=5kLiwXxXHQnedX40MeEdJxa8ZS1IA6g2fbEveDrAVPwMGSQc5gA6dVqcNQokWegPd0ka
	 WIGgbDtU9fP3xdYaRUG9FpqvfFY7ZWDpzhHtjGeXECm1iji+Fyp8kb5wRAHgx+1/cvfKq
	 zxVLArCjb8twVC6ELycG/TeP33WFCEMVqOFqFN3j8MLReSglFSwI4ayIZiQ1lL+Hk/TDF
	 FlvREEHOD+QaJof9VOJEkLAS66b8Thk66T8FlyXsW1L071oENlBtXDrBAf4FwXoy+CJTT
	 VAS1Jw4aC6vWMRptfyKdNX+y8qPyExiLtli4RKGEFhxoBG+C4aQMcMMhDTBLGS51t5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WCeTYwwG;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DC9606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WCeTYwwG
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so7996114a91.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187670; x=1796792470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcHaVKUmFkNjxG7yv3Jm795joibtOJooW0ah0fhLXfk=;
        b=2M3b+fY/cONkKVdMTE2ctLgruR852iRxnQi+tB/faWRDFWAg8ybJUlsutH+CppG+c8
         f+S1coVFSfg9m1pIzTLKIXCU5Ko+Cjgax/sebPzs3qxmNtpgetpkd5OeOKSFodlWu0rN
         sK43FrXUuGxhlDfAM7vcGBkVeYDkYkjvAAxVHHBmF/CepcXH0xtnbKxu62s5QKI83M/T
         JRCTG20lP/GM335jjnH4TBtARqNcExCxjGR/fg76v0nQ2HGQ3hDjDyzKqtaRxxsfBuCv
         spfQ41WSSRlCp6z/a6yVFTw6InmGb2phnS6+R2tsUvGXG1wBI82S7g7FstzLDUyXmmNd
         S5aw==
X-Forwarded-Encrypted: i=1; AL+hErH75zm5YkfY7kVyKwpQ0fiXVu0OWruXzEEziXVy11kVHTE7+jBOSYfvv+DkNtYtPw8ExhTs2d1U3PbJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/TDQfP1fbrqW523uJyyPIaf6pAOkC07GIf6vEMrDs4fqhh7k3j
	om9BvrmP+kPeonSX6sEDbfPpQE7RnGTRkX5RRKAAiV1Uqtxqe5S3vEc1acGJos1nIxUwVygvPw6
	fUcGdCyQQeWx4mUh4qWCsKwR7B7Qa/xTy5VZcBk8GTnp7FUWmWjakGdSNKIBRS05iq42S5sn3R7
	/9LsUNd2f4WYChf3GbsixZTkU2f95JjNsjPWt+GFV/n2rOJRApOW8QyrzDf9HG3YpfRH85x5iSv
	vT9WiImvp5eHzwayeZFKQ==
X-Gm-Gg: AZFdTZfdVzGikItmSd++tXdZ2nJpJ9uNMgpr0ctonX3giFWfXmFtcxTnR18cB74P+ic
	qLMVfj36vfhHgnfX9gWD2/UZNmHqMx6KEh01T5PsAkxpdhbnZlwPSDmuFaTtkyJb70rBerMq4Gd
	CbEZs4xhD3eXsR3Xyg6YgbhUh46XGJiLz5VInG1vq0sD/mYnMq0e1FmmvR7v9QHRcPqttIjAN7y
	QQOXBsp5uFM0bNrrQCDahwcq+UHUMuc9h4Xi2U/j5SwZwiCT/HHGDvlpcwWiuDxuJd1ZGnxbuFJ
	iCmld0RUjOuOCb49wLb/ZNbin0Zfp8jzYTLKMojI9+6d7jrtU8xpVZ6CYF7hFhlIadmLRd9rkiK
	BZs4lLuUlK/TVjlBPn7JexQcIc15701oMAsmGk7tI5A/AtcrfUVCw7+Tng+hLaDt9jh7/q9t8Uh
	HEZdkzlYUMYm/ItfvkFVrqt52Xo6B1sMVfjqIDnSC/3do=
X-Received: by 2002:a17:90b:2651:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b4dd2defcbmr17566461a91.20.1796187669689;
        Tue, 01 Dec 2026 21:01:09 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae12863sm25143198a91.6.2026.12.01.21.01.09
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:09 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c5cbc838aso264981741cf.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187668; x=1796792468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcHaVKUmFkNjxG7yv3Jm795joibtOJooW0ah0fhLXfk=;
        b=WCeTYwwGCAvFdzljKkYhdq3lCQCRdNnKEduz3CfNnvDRWsxRFCqfPehqEmA1oH6clX
         zD2w6hikH4iy6lrncweqN6saLDxP452wgWLIf8Unkd3El8SQ7hxO4gF2AzXv1Jn+l0fS
         YGLNlJLo3DO4sYMX1eHZ+4KT9BtGQnv+UZCBk=
X-Forwarded-Encrypted: i=1; AL+hErFtBdZQ6N98t2nj1LO7XZxBx9UvBb+u44gSgzTbhgzp4Ufhg6Sq9B0cK7IuscCFSxsQdtl/Bzf1h2jP@vger.kernel.org
X-Received: by 2002:ac8:5f85:0:b0:536:5663:5558 with SMTP id d75a77b69052e-55d769326ccmr742110631cf.7.1796187668453;
        Tue, 01 Dec 2026 21:01:08 -0800 (PST)
X-Received: by 2002:ac8:5f85:0:b0:536:5663:5558 with SMTP id d75a77b69052e-55d769326ccmr742110351cf.7.1796187667945;
        Tue, 01 Dec 2026 21:01:07 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm327794521cf.9.2026.12.01.21.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:07 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 13/22] ARM: dts: BCM5301X: R8500: add nvram node
Date: Tue,  1 Dec 2026 21:01:05 -0800
Message-ID: <20261202050105.4063409-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-14-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-14-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:53 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add it and assign its et2macaddr cell to gmac2, so the MAC address
> doesn't have to be set from userspace.
> 
> The nvram partition follows the 512 KiB boot partition and is 1.5 MiB,
> as on the other Netgear Northstar boards.
> 
> gmac2 connects to switch port 8, the switch's IMP port, which the next
> patch makes the only CPU port.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
