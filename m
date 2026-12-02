Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187637;
	b=C0xcjSuKL3B296/ZchD8dQ4SOjlkxOXl1Y4cUg6oFWDHcrfMReQprAKFVZVbtr95Mnfm
	 vmbinf2/qRIeGyXIviFUyIRGjcxBgHO6NWIDZqk+I/uU2iKS9j8I5UO/a7u+PEwhy0mMO
	 JVKpIO/ebB1+RiToUiuRnznS3HNp6s+Lek1TlR5TJDuE0VSStWZtzDhwee48c39RBX7Hz
	 z3teb4GTVDri/Tc0jDL3w+JY5jfvxu0VU4yx556WOFIRsuIDe6Tmoe5bkPtnDIPwgmP/l
	 TLyT8Y2X7OYGn2cXpz567G9jHvHo4Ypytfu45nq3lrqwbRUGgtIGBnLDtFo8NlvkZSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187637;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=JrjxSUWB2pvzfxufDHA9e0DuTxp5P+bMbmQMxacb9Zs=;
	b=Qv92oBQmyjz78NQ6engaiOoilA07oJev+v64OSp40O3fGXa7Ni0GEGkj1RuxxeNe8vMJ
	 fiWerEawbSVCvU6HezoHGv1lN9Znaxkg+oUaTDhW7O7EhwRqA+f/wQAiq6vWApmgOjFdu
	 hmFh+AZl+Xvt8bcfj6msrykqLepJmVCKqmgUdY73o/L994p9JDTDjB8W7PScUGB1lcPY/
	 lim+JC8DLvrnG0XR74gPBPbHCzHeTxSVbicr4L+isI5/9Ly/YZjQ55WuSpViqM4hV3pYX
	 kSHSuevW5NhB3kVeE1uzdpCJB0H5gbl9Am1jMQUI+Ty/cloL5QBn3RN0F85DYPfdfCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=B1QW0CQb;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B9A606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=B1QW0CQb
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f02f04a426so95769015ad.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187636; x=1796792436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrjxSUWB2pvzfxufDHA9e0DuTxp5P+bMbmQMxacb9Zs=;
        b=l8vftu3qvWk8VJGML3qkgZV09TGskMySIV+9H3vnzjn7fPXM3CB0/rJB0XKHIpG8wZ
         uIXyfDuxaxAmUmqFaALEuVQ7oonwtxiRqmZ+y0PbqXxU/Ro9X+x0Z+VOqbaY6QFrU/pE
         rb/L0zq+cUsyKX9En0yEHp1bbicVbYle7x4RnNLs/REpVzTkOtAkBbAVbwDZQ63bHKA2
         olQNSg5A0MTSLjnqVeSTZLoPtmfhs9/+LdziKqQufQtJEz+LLSOfWcjT2bQV2IGO32rs
         9A+jN0nKP/sxAT9Rh7OJV7dxQe55BXf/IYxLLMhhKkvLysNZpOHQR5eeJyDhiWzUwD6k
         3rXQ==
X-Forwarded-Encrypted: i=1; AL+hErFWn0PJL/PtWXrIW9zAiYYvDFGmiHCXW0s3X3w0Nwcubv65tBe5jClUcbvV+EgGaXNT8SjViv/bQncB@vger.kernel.org
X-Gm-Message-State: APuU4Z/xIfA3kasxvToCkXxCW48xAW/trB+lSzOHob3vD7kyd/GHA4TM
	6H0wcn/EPOCaUJNFP8Lx/e2lR1g//opfB4XmlKybgzT59E01QMUUI0KDG4YyG3Jk3xLo7huILcC
	ifIh3Vg8gid8bGZUneTFG5h0Hj7WewO5udfsddX9rBoaGIsWwONI7+V98K1PL25cnxXgP/ezz9F
	7pImfwb1Yp8M8OPfvlwCA2Fvz4y2HuJdBI0aeV7KV92eazPRMDm8ggsNAbGaa46AYk7kBX9ngh5
	KXVBGOC5i7b6d9YVET2jA==
X-Gm-Gg: AZFdTZdwfIxwvaisRwrBDgomUgDrI5uK5rmOukjMKiwnriXqGIhaxG2IbcyEGw+X0md
	yO9oqXc5FPHR24n7WV6egGgvbgAQ0z4LP3bxQH+NxtQ3AiylINYfyu2DKr4ritDbMHaMTphqr7Y
	Nz5SoVXLkifLhwe/uSSWyVazctSa6+/B10heDtSWRyPNuwpgce0M3qgLC58zndEuuhzPGoosmtr
	nO/jaNgS06b64CaWySt3AtoJvgFIr5dsjql0FAespTnm6495+BzFnk37+8JV9qquwHcZ5m0kPBb
	f028LRtfoTgXoZOhFwqjG3PTn2tnPpLhfP56GbVZ31aOGGeOE5KHaRqoO5xW4SP9AgH0GrBwNfh
	3Jr6IrwOVR+bFTGVfSD9bFIQHzt6vSmBnTS5Vvsqn75AWm6YTPwQpBmcDoaz7/yXczGmjrE68GF
	uu2LUJpwaXZgadToQqWf2uZGCHto8K9n5btX129SIn
X-Received: by 2002:a17:90b:39a7:b0:3ab:a3ee:33ad with SMTP id 98e67ed59e1d1-3b41c8d95f0mr40431576a91.22.1796187635846;
        Tue, 01 Dec 2026 21:00:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4d00c6137sm16955775a91.5.2026.12.01.21.00.35
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495a1f5e47so383122785a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187634; x=1796792434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrjxSUWB2pvzfxufDHA9e0DuTxp5P+bMbmQMxacb9Zs=;
        b=B1QW0CQbUsPOlRFicsrkPseJWOrZGp8h1lpBZudEKubPJeV0KtD+xA0WxhlDmhvgVi
         XH7bDA/tKV7QXy81IyZLzw99qpnWpa09mZDOEz2lJy098LrgjwMAFhh+3B1KLsap3Cz3
         JnQ0tNqARZPkudFGWyqyvr6GEjttfSd+T+K7Y=
X-Forwarded-Encrypted: i=1; AL+hErFodBnPN1AZT4DzRx3atly8bB4s3Xsy8m97PWPC8CkUDHB153SlOZkJlMlYKm1XbaZYuDZo6B5ey4e1@vger.kernel.org
X-Received: by 2002:a05:620a:240d:20b0:949:c60b:7b5a with SMTP id af79cd13be357-949c60b8807mr4953603985a.52.1796187634579;
        Tue, 01 Dec 2026 21:00:34 -0800 (PST)
X-Received: by 2002:a05:620a:240d:20b0:949:c60b:7b5a with SMTP id af79cd13be357-949c60b8807mr4953598785a.52.1796187634058;
        Tue, 01 Dec 2026 21:00:34 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4481c2sm2966632585a.43.2026.12.01.21.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:33 -0800 (PST)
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
Subject: Re: [PATCH v3 04/22] ARM: dts: BCM5301X: R7000: specify switch
Date: Tue,  1 Dec 2026 21:00:31 -0800
Message-ID: <20261202050031.4062649-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-5-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-5-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:44 -0800, Rosen Penev <rosenp@gmail.com> wrote:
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
