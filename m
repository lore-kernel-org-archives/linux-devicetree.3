Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188102;
	b=S8Qw66jrNbBXuXR57Ed531Ro811aYEj2q+++t3zX4Tgo1voKQcBlF3qeqOevF24A0gw6
	 JH7F8ulfBeSle4ILIYt3aIqtrNUlYWZFim/ekvL/0yC/rpjs8zjrLVkzBqhBEa1zW1c0t
	 Ni1+6r9ZYZ2fVl2YHpvR4QiXf7RmqXFmHNHNzJqraoo1uRhNuK0aM6pN2Beyq+PambTRL
	 JTz9zIvrdNcrHjz4dQmi2G19RwvHcCdJC83GgsWlcPJRJcTPS31WgIRhkefPReOJWfrs4
	 KLMLo/34sZKS8rnqpaDdCDoS/MxUTWEAPhXi5CQxdMlL43wSiRR2ja7nUkPwuyfUpfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188102;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=BwEhBo9c1Pu+0s2JRHqzCzoprd3LZZO5jmIKqvGIdYE=;
	b=GZE2/6nR8Ow2WO3bf55KGl4cSH21kZbTldgz729SD1KsbUj2DoCFE7qNk+VTQtVRZE/5
	 A1AwQWsLkPuiSU9zeUZKC7XK2UD3Zzaikrb8mYuBV8uTvrcGYJuWcLZWwVGGr8ub2bJFA
	 lr2Pcl+w3hlYh0Klxz6ZhzzwFyWIkFyl2zD+/lrtLRTEzLdU0uow/8FbNi+TYkFOGqzSk
	 hQPmv/HbsGLU0sT4l9RjMCdYLPYVPrma0hh8tFa/AmODWj3WYqQjbb34Difkt/yCymoJ+
	 nggYVOe82bn/avcdGHeWExME5Pf7AuD0Dd+ZONyNwF9ozItCZ/R5MZeMGO6prM2J8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KzAKGthI;
	arc=none smtp.remote-ip=209.85.160.227
Received: from mail-qt1-f227.google.com (mail-qt1-f227.google.com [209.85.160.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48558606A68E
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48558606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KzAKGthI
Received: by mail-qt1-f227.google.com with SMTP id d75a77b69052e-55c5b6584ceso90632681cf.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:08:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796188100; x=1796792900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwEhBo9c1Pu+0s2JRHqzCzoprd3LZZO5jmIKqvGIdYE=;
        b=V8YvXFZutmnL/FxYiHfu64VmM+PPX5uLA0nK3pVPHCXWzcBmFBqR0elk871g9OMoBD
         GF77CvazQnIJtmn9A2S4Edl/8rga/5+q+yj/aJGAp/L63jvtSNeiglLm8mcCUoSwAJaJ
         Tx+H0hKWlEMpLK1yvLhzzkkpPRZM6XW5ITd7j93sdKlKMChqjhYzK7O1di+Zm2jFJo+a
         SJJVYNnTsu8BN4+uvz/SVNcGIFpu1ZaBw3levmzD03V/TnBxLfVb3gCfXhsh9qm+DeYG
         1SYeX1J6DjBgbDe+6fZhuyZsGe/ibRlaIN2N+n2NCLgNq0LmlNczIjvx6MEokLCIoXo1
         bduw==
X-Forwarded-Encrypted: i=1; AL+hErFgGw0huu06EmrkoS71FpsNKq/sG/q5NIShWYcYtopSWzmSS/banT1VlXQjTN4osZCf50iW8eqdAY53@vger.kernel.org
X-Gm-Message-State: APuU4Z/cVwFhg4qqD+fGk6ua4UFHUr58G6i8rFo4A6q6zR4LXhLNlvVC
	a9z2FPJ+ldOhBbtfnnf8ILQP8f9qCDX/6Fdngzj2En2/8ptm6Mzzs7eKuYLmo3BtbaOKfCZK3yh
	Guevhb6MZXyOPLlW5dwaT5jE06aLwGdn/a3MALYQyTUmaoF4kAT0p3MTMMLXXKdaixWDoXaGHjC
	u4UrjmjVpdLV0O5oshvfEt86kd2v1TTh3JgIRpm5vHyUf9j87sQx0bnN9m8mgUyLuthDKnVtVwN
	2eVDZun74HmMooccguZyg==
X-Gm-Gg: AZFdTZcH6U2H7uQa0z3jbF3xWz1aMeaAzpt0iETD4oMukdEYVF5RhP6aNxZi+ctukDp
	OadPq5yXyE7zh0a2KGdKrUklSfJIVIPbt8F0xIOhSGct/NIM6wUd2igLh+5zLCFpyVuRqGtbBUm
	p1rKawRBgucuO35SkwFeCMP+f3CyOianTbvC8OvSPFOGbg5kuqBuacYhc3a9t+Kkf8M+xN5vkNc
	scmhG320zSDfAi3WbyXOE0yF3D1Z0TlycBBcqhN8WV+KKKSiLg16cog7FRORhshw0ESiGkZSxhk
	k1aiPs5wYGrLCqClvEG5ssqEzoDnsF/2DB+sdOPWqookdPJoIhoBXqVCL0NxoMFwdNy6TNSimO6
	/plRQwwHM9YLSc/B0qqSFiHbalkTQtU/OBXHgxQMv/DROjzMkcliFjLrTZwa/lpAMnQ/7oWZwei
	P3Xb+auyFq1CjTTe67MOapasRi3rXoC9Nj902K1xbNShA=
X-Received: by 2002:a05:620a:6482:b0:949:35ae:6458 with SMTP id af79cd13be357-949bab0c169mr7638302085a.43.1796188100116;
        Tue, 01 Dec 2026 21:08:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb01b456sm362965185a.2.2026.12.01.21.08.19
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:08:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so6190141a91.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796188098; x=1796792898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwEhBo9c1Pu+0s2JRHqzCzoprd3LZZO5jmIKqvGIdYE=;
        b=KzAKGthIs+TZS+G2DqEy1myx/zorENBnABU3ZFmn/ujT4PN0ZiLU6Kfq/GA1e8hxqe
         IyFZAlXYeayniuKuwTEotUVbLRsv6tk4RVlf0zEz9aO8iq8Fo6pCcdiXyloAfrZsmkUb
         XelIiPR5qUpX4Jky4OKOcAeKYCeWvbKudS/gA=
X-Forwarded-Encrypted: i=1; AL+hErEuSFYkL147Lzocg5Mn2RusqGb9V79ZYuyWiQh2VtN8Piq6hRWQ0qBrPTF/qQnOuy6wYuX5tXWmDhC/@vger.kernel.org
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b41c7c7a57mr43022920a91.4.1796188098281;
        Tue, 01 Dec 2026 21:08:18 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b41c7c7a57mr43022873a91.4.1796188097796;
        Tue, 01 Dec 2026 21:08:17 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a34asm60546372a91.3.2026.12.01.21.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:08:17 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Artem Novak <artem122novak@gmail.com>,
	florian.fainelli@broadcom.com
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	robh@kernel.org
Subject: Re: [PATCH v2 2/2] ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi Model B
Date: Tue,  1 Dec 2026 21:08:15 -0800
Message-ID: <20261202050815.4066105-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122101759.206056-3-artem122novak@gmail.com>
References: <20261122095225.200916-1-artem122novak@gmail.com> <20261122101759.206056-1-artem122novak@gmail.com> <20261122101759.206056-3-artem122novak@gmail.com>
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

On Sun, 22 Nov 2026 04:17:59 -0600, Artem Novak <artem122novak@gmail.com> wrote:
> Preserve the leds and led_act labels when replacing the deprecated
> LED fragment with a board-local gpio-leds node.
> 
> These labels are exported as device tree symbols and may be referenced
> by overlays.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
