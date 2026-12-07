Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665661;
	b=fj/nUw8HOGVQH41YZ9si5B26u2jjsaSGV3Z3ZEeSQT4zEKakEqW7cA+Uq9owMu5k3zTO
	 QW4lXbrd2JVY5ZuRyVmgGrm9ZO516H9S5fv1uiNiqBtTKpBhNWRaiLvLXFzu8NvobZBs/
	 9VrZ6LVibev8BGYPU/kwViADPbYeY0qVpOUNGmyeKH2E7hmIcX14pskiInHdsNFrxTjDM
	 7cPmm4J8B8vj/c/EpS3WV79aLS06raLw/eolyNI0zUsMZFey13yF5V/ApgcOlMHN/OrRn
	 +YHkHWhlxfz90l5M3fvskJb1gs1oVO01qI56L0ARf7b5H57/p2u0Fy5VpvYatHMzNQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665661;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=IhNnr7c6W1z1XCiBALWQaDF6kH8jMNYu+xufxsCtmOU=;
	b=AxV9wEA/GN0HrzL9m6r1RAcMEGXDbW0pSYvS2Nx9Xh6QQxDMvSxvFxTXw35fa65mRYK8
	 DKRod4PiHhNXHdD+vkXqEuJBBpt0XvQpT6Zjcn0Z2wWOuyGCEF/OxFkdBOkRn7B2l7Mlg
	 ws+xmyR1I3nFw2ucuQXvy0YprQk+itkW9/NefstCjCf2PVcXpgpJBN9FC+evfsKyzVkk+
	 O+ODaY6pMJRYKS0jkipf8O86K6vWyCjZa4Sysyj2QD4AWKMkaTPkFG9E8IZSsuj2js8Vh
	 jNmxs5AqTYiFHZ6s12hMJMeLgCY6SZs2OPdQ65sDpUvZEEX/oCnuEPcMqNXh2ydcF6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hCMRkdkv;
	arc=none smtp.remote-ip=74.125.82.97
Received: from mail-dl1-f97.google.com (mail-dl1-f97.google.com [74.125.82.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BE6606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 17:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hCMRkdkv
Received: by mail-dl1-f97.google.com with SMTP id a92af1059eb24-15ea896ddc8so4747906c88.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:47:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665660; x=1797270460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhNnr7c6W1z1XCiBALWQaDF6kH8jMNYu+xufxsCtmOU=;
        b=GlDw4EZTUO+RuW1Pckx1yNoO9gfq+Vutm/vznfYUoler+2KZq9LAZeMFeLlNePMAFa
         AsdZUgAbeGuhLNDYtWCZYU5Aq8OVhYvu1JvBJLBSYkAotfJ0neBQK64+16aKEgvVvatg
         mMu8cP50rQS+Yojrgsx3OasAZVu0qjbMPYmRPO61Gq8pfNK+FZNsSfTxbSnLmoYkO7+M
         4mq3S4jLS5qU7hUBn25vRd2rh8DwLx3yK87B01bL0p3yEcgFaYuPwescPt4X6YBTgUaN
         LUB4d4nYQVFLhvGAxX8ogOWSWPjKcho4MY2mlRfM0hxp9I5SJSBAnysroo/Rdaqz+au9
         sZGA==
X-Forwarded-Encrypted: i=1; AL+hErFcgTE15XhQbXolW8odupUZkUKLEqMIb9DVGsG0/aiCGSy/yBubgZFPlSTfQ7rvIh0RoN7H3osGqWkv@vger.kernel.org
X-Gm-Message-State: APuU4Z8ribbWxGT+aiFNC1yu33bvOkBz8YkdBsKVLCJ5FTd4Ld6rPnLV
	eZSSU5aO1Vs8JUV+am3QQ94eiNXdHw0OGBQRcMaj/1iv3q0ldUe9yOACc2WXur64qfGha+6cttq
	COz/xeaChrOXbw9ifVsCwLxt71iyljyr8seyjMxqaHSL2QBQQqmXOqhD2YOaYiDC8td2IF4qTA6
	1zyOFNNUvyhlAJmGb+Q5gqRGbvNZwxA+Pv4PBoflZ0rouTgk0UWix3kZtXMr97je3qiNGA/i6h2
	xz/hYgjdcjlBNhtBPGhSA==
X-Gm-Gg: AZFdTZdG1/SBjzBzs2oDWTxbIynExLXKtwBwM8rIukjbc/M7Wot8TA36WElPPzjzdWz
	/HP/H64G7AxSNsxue2ZC4VA9F11KoDGGTOd5j1PJqX8qXBlsLEsCrNzGFW62tXgEOmXkK6gytps
	k9FUymW5ShwkZeMpfni3w4dAbsQnnemCXh+TkHINkE5XVYxd1h+DN+hnySGzS3DOhb4t/VEvuQN
	iBZXsMJIfLP2wwzYi5KEHvG632WwajbA3yhtPHUrbCFuyy56xn3ZGXiShYuSiDcKfKtJuHdytE4
	NiUthBI9VM4vUVfeTFFVkwarm4Vh8WNyDDbdI9rD5PKwJgQKZ2NepeA5l/EWe4Pcpna3DLJARoW
	NXmMMclHn2gCGPqNyALuKuc4zLv3av9MqGdRxQIUeCOMUEaNIuPJDMUXTsuYI7/iBHY7IvdJYzj
	bt4s58E7eFwIAF2sGAmXzfMlQWKINpJh22IMr4WXs04aA=
X-Received: by 2002:a05:7022:b153:10b0:1b2:558a:d781 with SMTP id a92af1059eb24-1b5d70644a6mr10398399c88.5.1796665660065;
        Mon, 07 Dec 2026 09:47:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875222dfedsm1862456eec.28.2026.12.07.09.47.39
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:47:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso2331738b3a.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796665658; x=1797270458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhNnr7c6W1z1XCiBALWQaDF6kH8jMNYu+xufxsCtmOU=;
        b=hCMRkdkvLd/MQ0CfRGmW0xWU6v52byGAo5MLgyO9wIacoIQYI4px2s3nu7XITGhbmD
         +A4e8sATq9y89O5i7VZ1ub6Z/7aNpvhvpB3mA6nF61kzooGcMyU5WtS0sE/+aT/IXJAf
         Hs79oJjxo1W8UYvedwANPlrYL5k07uDeo8/dY=
X-Forwarded-Encrypted: i=1; AL+hErHOJm7uV3dioXAMVN2lBCERgs0gSrCbyMz+R8vqg8YZnYMVi5T1gM1UTsmhswkfUrWRWM9wjuL+notP@vger.kernel.org
X-Received: by 2002:aa7:9221:0:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8dfdd760805mr5051742b3a.52.1796665658381;
        Mon, 07 Dec 2026 09:47:38 -0800 (PST)
X-Received: by 2002:aa7:9221:0:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8dfdd760805mr5051720b3a.52.1796665657945;
        Mon, 07 Dec 2026 09:47:37 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee00sm6443948b3a.18.2026.12.07.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:47:37 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Ho Jie Feng <hjf3108@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp secondaries
Date: Mon,  7 Dec 2026 09:47:35 -0800
Message-ID: <20261207174736.764085-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205080738.1477219-1-hjf3108@gmail.com>
References: <20261205080738.1477219-1-hjf3108@gmail.com>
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

On Sat,  5 Dec 2026 16:07:36 +0800, Ho Jie Feng <hjf3108@gmail.com> wrote:
> On BCMBCA SoCs with more than two cores, CFE parks all secondary CPUs
> on the same mailbox. Extend the brcm,bca-smp schema requirement so
> cpu-release-addr is required on all secondary CPUs, not just CPU1.
> 
> CFE leaves the secondary CPUs in WFI, not in a holding pen. Correct the
> property description to match.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/soc/next, thanks!
--
Florian
