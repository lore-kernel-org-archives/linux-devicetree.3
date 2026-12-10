Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871909;
	b=kH+XxBA8lrja+ke4nDrOl8mkJCjhEPXJAclNIfF5ldaC2PjAyClk8rVzGgC7HoNRJRUk
	 fd6PSSG5pBp/F8sTryIgNjYDE6/pSeCD6I9UnUvNDNHBpT3o1tUmEGSRQSpQ72v9fd2H9
	 krJgCJA2fav1d76H/bqHbsq6289RwwNrgpMofyFigMhstC33ndn47GXJ1ZUzCAgsb5FXE
	 AMLBzNog6caxpOVX8IzhBa0alfp1loqjvWmsKyO399j0jmy4oWsM1L5wYt87u9S0QaKy/
	 0S3uGxY0vU1HXWbdDKTgutLCNpooL1E+GcN5oQ+DU3Pskq3LodF8V14xQaymR9+p3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871909;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To;
	bh=FVDO5rsUjLBPOHCdyj9W16N+ToMFuE9JCWT+36ASMiQ=;
	b=Z9X02Ju3izLcu0w9ETv2Ak3osW939kRQghIzJBXZtoXOvcyk9NqETqCDvBghwfidkX3p
	 LK5ESBIjycLJWtha4uiX9zVG1XrnPtFVTWarSGLrDVFZ31IcnDbgylw5NQhoYCFAhe4Ku
	 VuXPRNbiOvzKQ1C5atZHMq4hPQ2BQeIZe1Ea62amtH/u6MexVGIYckstokTVBVFvzfdJf
	 kzRMW1aRO3NxJN6xItu06kcPTiRev0mFLLqa32RHWt2G3e73+TjsAFZUUHmk8lr88uY++
	 wZFrE6JLWPqWXDrKrGCUHR4hgREkYkQogVTmPU/dWLgIWGn816cPrFDExQOhTRQugPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hH6Ca3wW;
	arc=none smtp.remote-ip=95.215.58.35
Received: from mta1.migadu.com (out-35.mta1.migadu.com [95.215.58.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEDF606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBEDF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hH6Ca3wW
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0/SCTqkVYsqZRc8gDvJqc/7z7SxgQRyTaQ//zOiFR8Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871907; v=1; x=1797476707;
 b=hH6Ca3wWj3kINRVEWzUt40qQrIYVHu1oOBEAtWY6YVwKcBYuXKw6WgefMQI/Qv8FTH+d4wCx
 /C8YV7RRGP6ZqgR2flw28BcJL3lseU9FFw1vuB/hZ25wfGIKBl0PYfuohpOJEP2YuBefmc7JRWQ
 Ca1Oe/ZS9By/jggBf4991JHk=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5a64c670ad26dffd;
	Thu, 10 Dec 2026 03:05:06 +0000
X-Mizu-Trace-ID: 5a64c670ad26dffd
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 11:05:02 +0800
Message-Id: <DNGPXG9006R4.2Y0F8XFR4XAD6@linux.dev>
To: <sashiko-reviews@lists.linux.dev>, "Ze Huang" <huang.ze@linux.dev>
Cc: <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
From: "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.21.0-146-gb5c16ebe1835
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev> <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-3-1412e6c93649@linux.dev> <sashiko-outbox-257307@kernel.org>
In-Reply-To: <sashiko-outbox-257307@kernel.org>

On Wed Dec 9, 2026 at 3:17 AM CST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] riscv: dts: canaan: missing Fixes trailer for K230 IOMUX APB
>   clock fix
> --
>
> commit 42d1393d20d25694f0b2eaeb826fdf741c91dc08
> Author: Ze Huang <huang.ze@linux.dev>
>
>> riscv: dts: canaan: Supply the K230 IOMUX APB clock
>>
>> Connect the IOMUX to its APB gate so the pinctrl driver can keep
>> registers accessible after unused-clock cleanup.
>>
>> Signed-off-by: Ze Huang <huang.ze@linux.dev>
>
> [Severity: Low]
> Commit 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230")
> added sysclk without supplying K230_SYSCTL_IOMUX_APB_GATE to pinctrl@9110=
5000,
> allowing clk_disable_unused() to gate off IOMUX register access.  Should =
this
> include:
>
>   Fixes: 8f0a393b7d91 ("riscv: dts: canaan: Add clock definition for K230=
")

Will add the fix tag, thanks
