Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796542009;
	b=bx+nTLYB7Berct3xjMVAW7rxDbUQ1xYYCV7ojtCK7ATW22i73FC3mhiKgt0p/cw0XUQ9
	 YWe0CfiWgNVxhmFwl5qFsdeiXxOOJH4CZU4bo5ZzOxu5ON/b/jQA7DOsdqp6r9fKU7D+o
	 vEUnHtF/epzIiie+W4jAc6vdmRcvpTTAGpT4OvzKeiyP7hJQbK0RIT2AYB/Fe3nNM5Ib9
	 JhHVl/n8KhD/zr3l+sexgRbtmZ6Ht828DheynxltnMLL5DEpozZk8Ll3jkWGovqytufqf
	 wSm/YDRw08bLVTZHEsYx3ET08egA19WvzYZAe4aZ81C00hilmJjH9PF5zykLmn7uUkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
	b=JQDRgiej7bz3cpQK29tEKc7YNlnX/MhxeQ45AI1GPqtFRKIHGLkncDwzKH4pwZxKx4wB
	 kme8IYxz3tKTpRj3Aut6OLAKS9fa3IdG5BXeNvoJrJs1wo7HFSoS7hHJ5dBxbSs0s7CjN
	 n4VLOLsz/XPb8g1Xv59USS0+U3HSY8Yn5BcvZgBMuCYlZYmX1MUtcBCX+HX6CeHMqBpQ5
	 fEMXDGogzBidyEl7LgNof742dj8y99t9Th/+fopSXd26za+UGYoqc7IsZm0Ct6Ti+5Smy
	 J7ZuhWVgMsX5zdYVNovnhe8LnWhvVk6Oul16WP8F3OeIsOUmkbgL/4Bh/JqPvrPUmvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxaBYSZn;
	arc=fail smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989E8606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 07:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989E8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxaBYSZn
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4d3dc583029so1512052fac.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 23:26:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796542007; cv=none;
        d=google.com; s=arc-20260327;
        b=Dx0gj2GW8GrvlUBnTx4AvVrHmZIk48Cp+v8UNjbZzdapDWAtLmiOS31loK9m7NQWji
         UDeJPVMV+3h2QHS7yBJ1/fe1XpEUGdQDrbWaAiThVs0kGuh6QiUyLZ2AN7tivIXZBQtp
         iD6hVaTz9fscPfIy8K2mMzJkkkoMTCTmdsywMeW3pO2x6ugbxv5+UHBl/Oat9HW1w2o8
         yeGKKSfivvrTXasudL4RfJcaXvUNlxsAQhSKsFWbwRfw/QTrhKUncUjpH2rLnIRSZeql
         Bcm8EnM3va7XDbmFRXptFQ8als1WkNEybs9+u/5fd6Me79D0SCsesS9psAQ3SlLDEtum
         B4Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        fh=axp1f6+1YGK2hhdQnF9mQD+G27l/Ry+soPTogj2gE90=;
        b=YHYUkWF4avZUqGjX3AfSHkAElopuMesUyMGN05Ss7YXu/WlUYmtjpRj1YHCxTddDLN
         DYzJ9y2533N7SL709cPcIZDMCAmo53n7SMZnuBR8TnVSwkyOqabouNVKexoNpmkiEvHo
         /w4pyzoPO/dJSe6QN9M8c7M7yKHqPexASoH6TC6q7bPbG/hEphMGyq6rdaezCsHfq6Ug
         +g78nln9SXwR31fFfs4WVEjIFJC7dytY3/6RIVa0a65ELqzuCrOKkaEBOwf8P1EgB2ah
         RBOY+ZzqCrwRkBBhqrQuzmaaFr6X+EwLIWXTlT+RhnhiG8jrpwdKZEwdgrpXSP+O7JyB
         yFcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796542007; x=1797146807; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        b=uxaBYSZnFHiwSZTiIU14DIxGp+MneLSS4WiVpSRx/hHBtf3/M5B+IQ39DrSgtx0CWS
         gcVO9YMJhUS56XfEo3fLpsdWdX2G3FyMmZkoFLBT6Uraoaf7tQOZc5GG7VS2Lta0zELV
         StAhGnUPWh88ne9Xtq4uVdUjssuuY2r1yMDq9+CxEptMlbE8h5ZsItg+p5oWfeznUR4D
         DhF+w3Wc0+IkYMoDVTX/mJU8TrUnL8SDZRKOX/nvg9ey+8xB3WoTw8XT3THMZfRXVKhG
         k34swNWV/Qw8qeLKgSCorXvQRMSOIomQtVPdYr3zX5v8siA3Rqf+NaQ8MUtMCcKY45Mr
         P0gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796542007; x=1797146807;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        b=ua2H6i8LZ7At2UHoXSOxrh/TFe22Yi8DGIjhMF9/k6MiDDPbdpNQ6u4qu97YFYrVo/
         e1aHPaVqmzAoJ2+c9//bif5gO9lFveKrSp22MSyqE8alrkhBoibe+LkVlsytxz3b70QU
         G/w6SptcMeWM+pfyk9oPerGtH73gqHHRkWeKxt4AgDb5AiDKhEpmSUWzDG7lBHNhiArQ
         Zxt8tbF4YDRZuL0aZW/8CufvQaQynRVqIJS5ze7rKFT1a6jABJXRMCRxu9PQrqSUVs7M
         scjJPkriyOgQPcPOCOab4mTUga8XiUgUdmpkL/gvv4/9lKOgddQFHJ5g1pEzgIjrlTK4
         pKyA==
X-Forwarded-Encrypted: i=1; AL+hErGXNG24qyUZui3CzHoeXxjNngyLO8yKmOlaxVCNs4LvIwlCYHrTYtT+CnpsR4QYnSxPQIofhPUHfRtJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8uVqJgfB7tqHR8tQnuWaQBftQ1V+NsuGvLTqUh1eBw4KI8jk6s
	1G0gVfNTWONvdSzJ/2EiO9kBlAnVr/c+qo8o1pvC7LV+44SbERg8YSdInrD2+D3H0/XLK6fJUfa
	VzBkVwVy+OcpTAfG81ve5OBbSyJ/ZH9g=
X-Gm-Gg: AZFdTZfa2iQFwGaLnkgZxpLyNdCk/yf6nmH8wDmSQiVQhZF4xXUqgWmGl36+CzoOiDq
	a3DewHDlc2qgDqjMVFXY9lwI73H/rNnTXUJ/Mhj3E6IFofPIlSnb03cMtK30e85bAtJfc+hUVfy
	Nkku1QOY/jp8V+64bbhLp232A003eUo1jJ0vSygLLyPYt6JsX7h2Azf0fd4qYyds845VMSLNRE/
	FYYoHonU+awOFCX3pL8xQjvZ0MWTYoOTFvVUjDSIjTGssBmKO5v4+uSMHRvA+W7Ufx0qE2uLgQJ
	M9BR/JBg8qiex9Lf8B8rNJIll5ZaS2PM45bt+T7OnSn/qAZkT1b9eYoudTa6ts7kUbIpbFhRXCp
	LLVyLAC4CwyR8lMEOMfT0usrpZJNhkErYARCzf9bjHmzf68QlPdw1jCNJebAnwnJJDMRV5m1eah
	gam4X+fAg0FdG+PyefrGVKvuXJ1ltSyIE=
X-Received: by 2002:a05:6870:9d9c:b0:4a9:4cd1:416 with SMTP id
 586e51a60fabf-4e3d6612109mr5653110fac.23.1796542007604; Sat, 05 Dec 2026
 23:26:47 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204143652.386911-1-wafgo01@gmail.com>
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 15:26:11 +0800
X-Gm-Features: Aa3M54oEGw4wH_fksqTkck3ZzfKDzye9qY57xMYIsbL5X3vT6Coq2sU8uvL4jAI
Message-ID: <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Russell King <linux@armlinux.org.uk>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Sun, 6 Dec 2026 at 15:15, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
> family SoCs (BCM6755 on ASUS RT-AX56U).
Vendor sources note this as systemport v2, but since there is no name
collision with bcmsysport, I guess it can drop the v2 part and just
use bcmbca_sysport.
> UniMAC is the same as in bcmsysport, but the DMA engine is different
> (DDR descriptor rings, 32 byte RX status block, TX completion written to
> memory, other register layout). I made a new driver and share only
> unimac.h, like genet and bcm4908_enet do.
>
> Questions:
> - Is a separate driver ok, or do you want this in bcmsysport?
> - The controller is reset by the PMC in the vendor code. I use the
>   TOPCTRL flush instead. Is that acceptable for now?
It might not be not fine with TX frames still in flight.
> Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
> WAN port of RT-AX56U.
>
> The board DTS using this is in a separate series:
> "ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U".
>
> Wadim Mueller (2):
>   dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
>   net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
>
>  .../net/brcm,bcm47622-systemport.yaml         |  57 ++
>  MAINTAINERS                                   |   7 +
>  drivers/net/ethernet/broadcom/Kconfig         |  13 +
>  drivers/net/ethernet/broadcom/Makefile        |   1 +
>  .../net/ethernet/broadcom/bcmbca_sysport.c    | 891 ++++++++++++++++++
>  5 files changed, 969 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
>  create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.56.1
>
>
