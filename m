Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338931;
	b=vrxdnplU65dVNM4Ppp8CjX5dyXgVj7Gy96Ab5EqRIk1lz+eSM5DKhJm5lzaW/DBI5B+Z
	 ckNiFPcE/jHnak4LovXAyl2ar7Eeq5ZAIn/gLNRma2y3kqnTtd5PKPVtlpmA2+kZp4W8q
	 0EGyDzsz8YXWz9TX8wew0fbvfUudmEO1hc9Mlnk6nE93Q2qPxHtfRK2ckjvUqygOXQG7v
	 AMebwf1mcZ+GO59YQVg8oJXoRvoQnkYQOgCS9/UMOIoHqZsMrkumypNdBSuXnBLHnj0Sf
	 a87P9YvGe/yystm1yuXWeR4bS99ClCLGeHt2EOLL9I1e8IvaZjY0kP1MRumbb+XVn2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338931;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=e0ez7cBPN4XJiWcBOqeM94K1VAgUxk+6kUeebLI2occ=;
	b=LJOCvR9g1jcCcChcsXax8Nr0NSd0CZPw6Dg/Z28mMBSXk8bMxFposIap+I1CoYo+YvAf
	 wERiyiXVLjMWS4h3uJQH0/1cH84Ri2Q3TEe0I+EcWpH5qcibqAzfq7dTcPiLk++FJwi45
	 gcInmxPFaLpWoY9yo0aZueeXaV1ST8qEzaohewbdmBPT8aKEYTy7xT8u9XmbBH/Wxs+jB
	 BWEXEV1NvH53Stf/sjFlmMVCF0udEeRwOXAnmXTpUjfOY/6dZlue4JoD0ePEy9xdTJ5wY
	 QojrXKng5uY5TnLc0MC3rH7752MjMTjeC4nAuMr6Huxt5GRJbLhY7RMtKzk2Im9jzWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5149A606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 23:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5149A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d26094beso3002057b3.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 15:02:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338930; x=1796943730;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0ez7cBPN4XJiWcBOqeM94K1VAgUxk+6kUeebLI2occ=;
        b=rpktN1EeZhvVdj5joATPGAjHsNbsEjkuRpkTg6dm2NnCmyIL/E4AMaj+djKLYhCssi
         WBX4tipcRaVurQG1wL5OKYLjOH9kQGLWaHXTtrpN+ZUmh81qeL8IczJcG0WdNZpOHEqo
         fOhROL1nmHFMOuaYwC/GMxgJm6KjMRBlcw+DRl+Gp5TVuiw2s+zUEmUrV5gxDL7rAlFX
         C/2tGDAS4YRIkdYRwXTSWKV8TZNCPq04RBr7vxIsuGN4lzuIUrvYbgTfaymr/hOhPvq2
         uAGoaEmBW6otKLFCyqvmb/zrdJOcyG5VrvIJqNqbX1ka/JmSlJL8st3DbBVDli8dyeAN
         g6rQ==
X-Forwarded-Encrypted: i=1; AL+hErEecrwIuw3GO4tW/wEYmKL4QEgmMn7QXRKKCjJEJCEl3amTZOVbga/4CUk0x8TQjNHzsf9pVCB0VZSX@vger.kernel.org
X-Gm-Message-State: APuU4Z89bb2nfCsYPh06igSjKn8SPIoSiBs8o/raF9i10fZ7dCLo6rpi
	P+jInZCg/gkPaOz/tb52o5uFAuPeRZIfwgQyH+xB5fbWcjoBEjd/iIe/
X-Gm-Gg: AZFdTZdbhAFZE/eM/EiJfKbhuXi1F3OAFI87FIfD7KxIlYT7ZR2FAap3heWMdy2mqck
	majrf2QQmBPs36023+OsqQzFe4+nQnfmrKnVrckExTyjdxJg7TliBac6+bkRKa4Nsw2P6QFH0NX
	mnBALcCTijBGhREXxjOJHVPOIKdnvPOVJnfjeM42ZvuB4rmmr5fc4F9jN64oUw/SJsJnDThx14u
	VyVKq45Ys7SM+9buLjQ6YrUbqeysocH/2b0mprGtKIhheDkxi3UGhqeX/BJFl3Lx107Di/IGU2O
	iBslpYu/eYTpdSWbH6pipxZQ/aop7eC0jcoHX7iTK8dI9QH+i2juAXICOSj2ARRP9u736QYlXEi
	5DvSM1/nCMfB6iWm5cI7+7tVU56qElr1mkG8I00DsPa2/+ph3zifDqPPf074158NDmkcfWT97Ns
	eXi3Wg8NtwGKY1kq0XNVrH0JXGzoeeAvs7itm0rhLqSX1t9McgLuEcHrjaE/zEPxsbYvrGf+/nB
	auzmwMsPGvi9iszSrJ9gfiNhZQnbsNTRWFzlz594TSkV9QnhNnq5sWnjVX4/4xBbmsYZmdOEbp9
	XEqAwziAn0YECwwdWcevFEXqh1h8I66HmCtB426J/HyeTItsY5goJde+DpL9At/3tqyxJlG7pW8
	yerarVOO40NNwb8+i08nO1BPkmcUsj0YE
X-Received: by 2002:a05:690c:e3d1:b0:8b3:4b5d:b26f with SMTP id 00721157ae682-8b660da0ef6mr2281597b3.50.1796338930304;
        Thu, 03 Dec 2026 15:02:10 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d547e7sm1830147b3.17.2026.12.03.15.02.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 15:02:09 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-next v2 1/4] dt-bindings: net: add the Intel CE4100 GbE
Date: Thu,  3 Dec 2026 18:02:06 -0500
Message-ID: <20261203230206.80920-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179630953121.127483.54201531801061673.b4-reply@b4>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev> <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev> <179630953121.127483.54201531801061673.b4-reply@b4>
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

On Thu, Dec 03, 2026 at 03:52:11PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-03 01:13 -0500, Joseph Telaak wrote:
>> +  managed: false
>
> Why do you need this? What is your intention?

I meant to keep "in-band-status" out, since e1000 has no in-band mode
for this MAC. That is a driver limit rather than something the binding
should describe, so I will drop it in v3.

Thanks,
Joseph
