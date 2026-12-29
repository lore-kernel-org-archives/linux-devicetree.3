Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517243;
	b=OVfXrZCG1r/F6w70C/qaax70aJ7avG6hP8v3ipTqIpfyoWUPiWZ+7DD81rNTlu8+/0w4
	 DNL3dUKnOsMl1VavLg+ANcrRgFsiW7Jsj3M6TnrVinYWXQsBOYjB+yDmLmRCcpDxxhmh7
	 N08ZIQrDfhHZP79a1/KAltwYETJKAtxmaeAw3gFtROkk1h/aRzYxrvc/3zlRZmBlKLb8H
	 ilOpMzNtq02W/gwMa27LKBG2Q6ZyPYn/jYzMKNqIAiMJ8dsJTf1qkbdOTqDV9FbYttNCs
	 3IILi8BsvUC4hIoNaMs85CNnKDTItWAsOMYoXWiKzbcad0xeMB0ZzLxNuhpvg4/S4fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517243;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=oTrSMQqyhZdqtJRtNxsqHJZYY2q6ZUw0R/1mJpgk7yc=;
	b=OEiwyNFp5ZS1Y/flglVgSSCk8fyRe4sDiep/t5wg91S5aaGyF+366z9CmypXmq7sm1n7
	 JGKcO9CstBwqikKN1yxTAiPYBX8MIoxqaDoYzV5X5o2pIVVYEB5HfVWSR82kI47mLlZYp
	 YeSD9mvFZBXQtNi2DL41GEDk8/TWFH227ltICjr8NJ2UJu6RX6jwghl4Su78CCmqzN8vj
	 cI93E10Jzk++ahQAErWhoA8oK9Di1O2lC4FQ5+hXJuKZj6smUvemRWd0wcP0FqZfR6JjI
	 vFIzlmDMhXjY1zLW1E19GrmZdUDblgRvB8eh6Q3M/QNMjQMFVS4q7ahKuB/2VD3CQGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KMSMHant;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FD0606A69B
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FD0606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KMSMHant
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso2479558a12.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:07:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517242; x=1799122042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTrSMQqyhZdqtJRtNxsqHJZYY2q6ZUw0R/1mJpgk7yc=;
        b=cEQC80qkZQco6jvBNiXxwK4lkimtJiILY8Dd0h+fUe6OvhY1q5BW16C+OR71B/Giyf
         gd0HnXb643UXd1TE0vNVbmLdzrJrIwIJk4qV0cUpsD2aKsHaYsaG26Ep38XjHfCthmka
         6rI2CWyb4sBHpX9HVP1/TFlf50ASVUOo+DZV1u3CWVKKl1jvu93U3R7OpqVQsu7Qh6gq
         nk5Skd9H4H2odHw5lTiGtNTzX5VeILjPj6/0irKnfI3gb+XbiAh9e62XGqtOXP0/LX+B
         mZivFGQDZPSBQMaw2zLkXi71V9iwRlR/UngZ55ixnmze5bYPqKdm6JB0GuCsDiIfi96E
         qIxw==
X-Forwarded-Encrypted: i=1; AL+hErFGx/PuJSWBrDMUhSGPz5Ry1+8VObWx8t0PWPYISqXh6FLzNmM9OmrjGX3GSQMwdPrzkErkJSHXDUfD@vger.kernel.org
X-Gm-Message-State: AB4q+uHDkCPqrO8IP7uNhGj7434TdNAbfW+dSOivV99cEdZs+o3M1A2h
	3cJsmheS5kUcoVxQkY38L4k85AoB9HoJ3yPGy+T84/gPYPxexIUOPRNCIosSm/pcZBm3MZaYxi/
	LDfDUYoFRATcTZWYiiyfjWc4C9NduvZDZw7AezdpfIBo+hWmURxPKvFzVu3CosKMSuLYbd/p+Xp
	jtqQa72GZHME8TYwPQKC10Tr3XWFsyv43VtJob/Uwr/VNrKwL+562h8oswZ9+te2eq3Yxrbmo8T
	ldTPgs38Noil2VfprssVA==
X-Gm-Gg: AZFdTZfNIJg/OFf3YWAQO5W3Xy8Ax7nG6qi9Hrnha1wlrrXAGHlDTksR9GrYymJbWSS
	BcMgvefqI85O4+ifR9h+89NJSz6Q9L32uFt7O3H60oU6ieiAsUx0uHJSoc2HlV6gRsqWpbvoZa8
	dOXMzjEYnTMqqSPGrOEkmDrjbKjo/ROM03inxM8BMQWKz0noDMC2Zowwz6OOG2grqszOULtjo2l
	Py4yyTp5W4oVRFnyyrQaovMVnGWnW8I+toGQ7zbHcKZZ+YZt/qm0DfsQs2wcDAIYzZQFviWH7pK
	RjFeWAbjWC8ybPLpyJk2nqqYb0pfq9l/PMoHS3YZHu2N71Cm2dOScooWogj99Lwq/lMIczBmqtX
	zuNuLteCShdV8+O3YrcbTzKqoniv2pMk+LVQy2lNOJYzdURRmMI/KvP+crlCJQkwXm21RxmzbV/
	Jmccobkq5b95gk3+xzpZMZHYuFb9MPYjLJkadA/9XKihjTCnK1yIg=
X-Received: by 2002:a17:90b:1847:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3bbbaeb5620mr15986423a91.6.1798517242386;
        Mon, 28 Dec 2026 20:07:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bcb52d2dfasm1053222a91.1.2026.12.28.20.07.22
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:07:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so1069929785a.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517241; x=1799122041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTrSMQqyhZdqtJRtNxsqHJZYY2q6ZUw0R/1mJpgk7yc=;
        b=KMSMHantYgtATMV7r/w/9uFczHeMnNTBQELx6H8KhJK1LnE1UbelHkFhS3gmVcjNNb
         b4KqWsuG7JXixybKtYGKttqgGpBRCkWpkFMvnSW76oPqOyCUVfyK7aC2lt//1ITO8tjK
         Nrfxvz0H4EdQ3SC62q5AV8gt/oMJMAPU6eXiw=
X-Forwarded-Encrypted: i=1; AL+hErFPGqNLl6JdqFlxcmXQktVotKCdSOTLsrwjcahQGF2VuJSwJ/3YIXBjj4ar/AQRe/5IjFm0iilm6JUU@vger.kernel.org
X-Received: by 2002:a05:620a:7101:b0:955:ead8:32d1 with SMTP id af79cd13be357-95627d161c8mr3710861085a.6.1798517241202;
        Mon, 28 Dec 2026 20:07:21 -0800 (PST)
X-Received: by 2002:a05:620a:7101:b0:955:ead8:32d1 with SMTP id af79cd13be357-95627d161c8mr3710858685a.6.1798517240709;
        Mon, 28 Dec 2026 20:07:20 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95409e1bb06sm1933009585a.36.2026.12.28.20.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:07:20 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vivek Unune <npcomplete13@gmail.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: BCM5301X: panamera: drop cell properties from switch@0
Date: Mon, 28 Dec 2026 20:07:18 -0800
Message-ID: <20261229040718.3480765-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222003420.75744-1-rosenp@gmail.com>
References: <20261222003420.75744-1-rosenp@gmail.com>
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

On Mon, 21 Dec 2026 16:34:20 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> The BCM53125 node has no addressable children (only the ports node,
> which has no unit address), so #address-cells and #size-cells are
> meaningless there and are rejected by the b53 binding:
> 
>   switch@0 (brcm,bcm53125): Unevaluated properties are not allowed
>   ('#address-cells', '#size-cells' were unexpected)
> 
> Fixes: 2bebdfcdcd0f ("ARM: dts: BCM5301X: Add support for Linksys EA9500")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/fixes, thanks!
--
Florian
