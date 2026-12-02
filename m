Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187604;
	b=WpqboLfo0jZ5SEE6gi8CqBlzcvPkuHhcaHO/q2DEwhKveThzRAIgnb1Dhwuk46tZo4pE
	 FdR4RGf2W1bAQvQja2jttXK52yJXO1kvW7g5iAUq0nEJPmUZLC40g4mLuYtjJvXE4OjNK
	 4g0TLnBK8s8B24Dy+ycNkOGb2kGlA7KlpNI5xafj5uUnkdD3bBlchXzxv5AboAm4RCQVg
	 ph7KUmYUUOm30y3+3OwB7V3L5uT0EQrQpYWbKP/0cK2sNFEUE1oZbWZg7DjGI0rx613/x
	 q3oCjt+jHbt1D2z+vkTnWyiSAIKUo8sE6YsN0N9c9ymFeG8e8GOvF/1Se0wlUFODkfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187604;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=t17XrB9V4OkLGaoYtR6gEJ0K/W+z8LeKwLfYfZ7P334=;
	b=f08oleZOdAmGyPAhQg/QzT6mqfHcZVH9Vym+icK1qzpucyvzxcO1s4ra/Tf+U/IpjDir
	 8CgDt0aPSW+KGlTf8ET4XyLLfiqnOYqM4NF0bwTpWvsp2UhSkcCA9wbgcBsR23/yUuNuj
	 vFrxQWvg/v5G4iNHDqsc/7W/hGbaaWIOKMjcaToGZh9Ke5cp0zX9La5jeFf68O8vHtXhw
	 FdZK3HrgmNyMKEabU5u1HYuVTdccW8sXOkMnagCmQpwJkK9WbWyfESrPqMthT+AV0kECw
	 sR/6ZYTCVJ9HQYoI+KT8syAJl4JKCcDMwkmIg8YHdFJMGtSca80S/AAXfpMR2SjNcvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YihKLl9Z;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD9D606A329
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD9D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YihKLl9Z
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso5203467a91.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187603; x=1796792403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t17XrB9V4OkLGaoYtR6gEJ0K/W+z8LeKwLfYfZ7P334=;
        b=lJnIcRo9P9MOQnxT7H5P2j4djCSfmPm3ciPkCu+LIFh16C8wzvNCSIWzzA19ihEgx7
         Lg8oTgic9tqvBWHFn4n4+6YkMM3LPMN8bmwGpbaSeg8bT5aY4uAXfSml31iP1BRi1XJv
         lyjSCAYJrGNazO+FtoVuT3NiXQkpOPp/tn9d9w+yQ2ijz0xCb6LBEQ9is3enpSNfdBUM
         JSjuLVxMFPDotlz50W/7SoG0o0jEMhb1ez2AucsWhIx6Gpu6ykEuiBCSzjOQTvMQVJx5
         26Obw4zeieq0H3nP6ncIQ8OvLqT8ngJtl7cacp26Lia5xn/KnQkQFNbywpSOx9oRjDHX
         XT+w==
X-Forwarded-Encrypted: i=1; AL+hErHv57pGuTybkcMPszH7p2FhGDAm8uI+lfmHu4WLNXyv+gF/pRHy58zrd2vwSHcrSkj+AFIW/5xACj5i@vger.kernel.org
X-Gm-Message-State: APuU4Z9XymDMthRbxYrxzUsrj7hr155QWtUu8zosrMOxR4nMSlG+pVxz
	LEneXHBzNNFGbfu6gmoSjLBB02X/NDuWRlJHWal2STHIL8utv8Xm8xcF7oeKj+EqSUJ7a8t5rab
	00b7hxWvDAvji9CDU1WnRMUEqgg0/a+XcNO9ogA3lU4mGGW41yjUWK6Ad4Ha2SY0NhVHAeZfMh+
	o5nbO/qgo/jcBqCwAq+eKP8cREhgIPJd4JLVBDBnjmF/vWeYoyQrv+E3Xoho2Eqmi03Si05BglU
	b7g/vA6O7Af6AZHjLW2rQ==
X-Gm-Gg: AZFdTZc+arkznexXtLrlAz4GkpjYQc/vZ9vmIvbrch1TK5l+bSPPjjUOCtfC/8puCvg
	zRyzx+o5jjCYE/9q0O0nRiiWniy4znKyTRMdUIh/rBfzPLQUafThsLGiWi8W+ky8q6gPIyPBhd4
	MxjyyJVUdf5boAvjcV0brBTiAJ6aDz1K8YhVkK6Gw6MfPVr/CuN5wLPLfA7Kvczwk8NYPXr8VNF
	i709nfWn/qKpqOMUy5j+2LY8IxjMOCeVHOUBSQqwYk/HLZlomE8XmjN0KjZWLp9Kjr0I8KBjwwk
	hYoxrGfos9J7bKCxLNWjZHPrK6VClL++IORRn0Qu+BDJ/q99Joq1CNqcMVd2Rnh5hPDmuzaJAFi
	cBe8omRJWAPTa6Oqk+HtkrTEN3BhntkcH3HEngOyVKgBpW/s1FqNTIuzkFUK1dQMnH/J2iWNAxI
	SfxZd9oWyYI9t/IhXA0Xvo5znnf6BFjtKO4w/ZDLPfLlE=
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b41c95e7cbmr40795256a91.48.1796187602718;
        Tue, 01 Dec 2026 21:00:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4d00c6137sm16954547a91.5.2026.12.01.21.00.01
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso1709221385a.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187600; x=1796792400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t17XrB9V4OkLGaoYtR6gEJ0K/W+z8LeKwLfYfZ7P334=;
        b=YihKLl9ZH93xfsIl++R0dbcQXCFfNqSEs6HZRviAwddljKFSqgV0zP9sJodasStvsr
         CM1Sx0eyJ5Dis/vfQkwpXE9S0yYt7DeXsMZYMbWE/J2qE8MIrJVZh4QDd+CvdsfeTq5R
         uNj2s26MGzUPEUnVve5buJ292nL19SgOOrc/M=
X-Forwarded-Encrypted: i=1; AL+hErGa68bbTdPjc6Xnb3hMiOxSSBAnOGLxBCmWIB9jedLHfv0rXrUuMhLKSG0t2lrwlM9xxNtxTyfEtfvm@vger.kernel.org
X-Received: by 2002:a05:620a:46a5:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-949bab1631fmr7071214785a.71.1796187600352;
        Tue, 01 Dec 2026 21:00:00 -0800 (PST)
X-Received: by 2002:a05:620a:46a5:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-949bab1631fmr7071212685a.71.1796187599895;
        Tue, 01 Dec 2026 20:59:59 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40ea12sm3015739885a.35.2026.12.01.20.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:59:59 -0800 (PST)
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
Subject: Re: [PATCH v3 01/22] ARM: dts: BCM5301X: AC56U: specify switch
Date: Tue,  1 Dec 2026 20:59:57 -0800
Message-ID: <20261202045957.4062378-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-2-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-2-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:41 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
> having to handle this in userspace.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
