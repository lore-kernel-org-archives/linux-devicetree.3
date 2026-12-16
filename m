Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405121;
	b=U+EaPbvoVIlB7nfZ1SbUsetrjo8ps8CiwXYIUcTUgaFPGidx5sSwheesdpM3WnZikvkS
	 IvtQ99jTdU/UqfaFPE/SNIHc2hsjU5rr0HMiUWYMY3Vr4ZZbjCv/nFJns5zXancpbBJ+Y
	 2Tp8WWEqiQq3WmAtenMK34uIpMQ7ly7LhH6RShCuHWnbxwXv7yb1n3bBTYcs0YvI+juNn
	 xJrliIjUWW1SYeGYBb/iBeJ4bWXDYohjOIDv+MNi0drYm8gSJ5QDBDqSv3nQmonFsGyHM
	 ZFvvIpAaCdzQIK7dbVXuEWm0/EY24DHntgC3wVvTaxzj/jNuoAKaZ4y0eBWyJJ69QRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405121;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=gqMybFqfC3VZKbTxIF1D+b8iN3cGErlgk6a8AObSP0M=;
	b=IaQBPdK43DHvt5SESa/Sj8Y/Pv6+tiJCgI7tDqJ6ygkB1dfjr/jPDxHL2i8ihfP8ski0
	 YWAdz6vqQW8bgNIrLJunPJ7xF+RcDsocEwBawEJVqN4T9GaoN/PlxPF3Vqt7ZwSPZjo0S
	 QzJ1NYvG6iXOZvr4TeDh9gmipD372s/U6QpU6jj8+byGDwCm9W2E86XGH/RPMBHEP42GK
	 jhU6Q+vMBV8dNWoUpOlHZItpzVC80VFYLAnIozMv6X57O3U7+8kWbeYK7D9E9UVMA+Qq3
	 WoPtT/Lv3oLQ8MJgWpnZKPLL0ZvavGLwqTHkbhKOp4hh0Hd6iO3Bfdq6Ugvn8j3+TMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=VcBag2jC;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170A6606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=VcBag2jC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc
	:To:From:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=gqMybFqfC3VZKbTxIF1D+b8iN3cGErlgk6a8AObSP0M=; b=VcBag2jCic7+JYmSPLguz0HQ3B
	hUBEGLiJdsFY5q0T6Jt8pqbTKFmxzPmcLuzoRZR/RBq0Nan6NjgLWSZBskugvBHhyHSII3M6qIAC/
	aygbNejJd0JySRpwPSTKmhXXmfduHeZGXfOtkCmJUjEfIzDJ5nNa2cxdsuy63yGSmSvkHCLId2Zr4
	vDs2aGMy1iSHVebAW2743jIbrXhu+mDBvfURytrwzHfpiHmKApfMJBFjcsohiBn7LzjQtezpoR+HD
	ePIHFlq4oGpeZo1H31SWKDGc/fT94X5mRLQWfCb7OZsw9rK7PJW28oRxikMm2DpTV9YGAbnRUjKPh
	2OQw9hAA==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:44454 helo=[192.168.69.52])
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xdjB9-00000008dPK-02tf;
	Wed, 16 Dec 2026 08:11:59 +0100
Message-ID: <6df4e756-65e6-42c9-b59a-8c88afee233e@norik.com>
Date: Wed, 16 Dec 2026 08:11:58 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for
 PH128800T006 panel
From: Andrej Picej <andrej.picej@norik.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, neil.armstrong@linaro.org
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-3-andrej.picej@norik.com>
 <sashiko-outbox-255965@kernel.org>
 <370b53ef-30ec-41fd-a801-5c25533c5a16@norik.com>
Content-Language: en-US
In-Reply-To: <370b53ef-30ec-41fd-a801-5c25533c5a16@norik.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Adding Neil to Cc, the Sashiko review went only to a subset of the
original recipients.

On 16. 12. 26 07:53, Andrej Picej wrote:
> 
> On 8. 12. 26 09:08, sashiko-bot@kernel.org wrote:
>>
>> [Severity: High]
>> Does changing the assigned IMX8MP_VIDEO_PLL1 rate to 506.8 MHz create a
>> bidirectional DT/kernel ABI break across all three overlays?
>>
> 
> Yes, patches 1 and 2 depend on each other on i.MX8MP. With only one of
> them applied, VIDEO_PLL1 is no longer 7 times the pixel clock and the
> LVDS output breaks. With patch 1 alone I get a garbled image on the
> phyBOARD-Pollux.
> 
> The affected DTBs are the three PHYTEC overlays for this panel, which
> are built and shipped together with the kernel, so in practice this is
> a question of merge order: patches 1 and 2 should land in the same
> release. Patch 3 also needs patch 1.
> 
> Neil, Frank: one tree with an Ack, or both trees in the same cycle?
> Whatever you prefer.
> 
> Best regards,
> Andrej
