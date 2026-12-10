Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893070;
	b=TVw6HEDfrUgwZ+UfyqXZsNsPn8aNc3gCvsne0LVtqNmXeCVNAtCb6Qe6Lps/N56KP+G6
	 Ql7CDN0zkUmcmOMHYAq7ZJGNscYGxqFpKfIpkiUrfxHHdgtxmFrxQi2QhIUYTlU++sN++
	 rjSfwW0Bq/rpI2a4jmbjuWx33KmiMUIBaa92LWCShOwx1RKc6/x7jWssgkkG5pitsApO0
	 SsATYAY4jFf7tSmX7UqI8DU0gRPDahng3TDBgLTFrp498sqXiUQPmvEzcXRJ2XnG4shBr
	 gxIDEMsdFTUEDV3tcsPj0lZ9RxPYPwcSOrqKomz7jye8dQgYh9/GPRYMGo7inyGwY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
	b=NiKHukRvXFYviLCcBuBmFUcyK8T15M4HoYM20ogiWGmd/hR5ekKQyjYnHJWsY7ZcqWXM
	 M/Te4Ejk5TI4DHqafjsQDcH8M/v3D5X0SMC6aTv6f60TgglZCJFE1/q34dJ6J19j63ymQ
	 2gD+2Il6VPKKIQ7NzORUTjuclSWrC95JB9rr7fPTzqzVzNV2vtUio36NPfGOTDK76LYTv
	 dq9qhlLblOZfViDUK8rZQaMU0mHe6KiJYBxTgfgvKJhSaprWyuCF+xLNgyAkXObpFGSkp
	 +EeNEvKg3WBXjKbPzsVbhpAl7UDVTjb7zP1ipJvVX9T2QFkjUEZ+cX5L/Zjz/eKrdeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4acA2x;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BA4606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BA4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4acA2x
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so828510a12.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796893069; x=1797497869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
        b=fA4acA2xiAhOGNG0t0uVARSY/apnBW9Y/RB5UdNP2KXzTrp4F7zu5VAsmnSlcCQZ5p
         1NA7vpkpb0G/7N1aU7mejOMfLBX5D6jjlQAi4NZ02db9cSBfBW80k/E1SO/uzfDyAVTr
         tQEwItDIkn8LybOZY/Turtqiiybnlceih4ajZHfDWu9vN2Pk3kA8nk4chIniuEZcPO3u
         eslxfZ/rttFTqng/8vcttT6hZTBms2hxHqN4p5Y2mwSJNIdW2PD/l/Ee2Icg+1onBo0B
         DkJAOC2JXSWIhcp6vc9VQtp/lS/iHD/Q1/i7mSN40EyuOhQUB7k3IGt24ChXffDOxR/Y
         MjDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893069; x=1797497869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GPq7uQPqPKPgohCnh2Bp+2kGIalCDKRegstiTGHLe1o=;
        b=CMa+wtpD2f2PcVR5XqzjtQ3bGKLz+eKFS6OoPWGb7oZEswsRd1I8vjx9mBGPudoENZ
         0iWNyiyzrvFb5HWu3yRYrkv1BKOS8dZJsMBBpTHdx6VJiNbvej29NNc3TwxyvuYCwOnw
         mQKo8shNVHktFr3BgZZUEaJbUOgGg2RO7Cs9VyBJeVCeq2R+0cBbgrFvju2ehN2lOkYo
         ybBbZtrx5Ntb0m0ZDu1YpDp42pLUQc276LSfdgBSzP1CMBMiAROl6WXqeriVn35+pWR/
         dKXMbLc82yAF7pTvkcgdJQtT+Ci45YRHmsumK7FTyYScybxqMwuNoUOMtVtGZRGCyBuU
         CNig==
X-Forwarded-Encrypted: i=1; AL+hErELmARcM7N+hlyjvhQ1I600qmTK9kzE9XyTLBrRfhJUiHbHqezGA36qbrp3ZhCHDRqfrT6jCws+7WHO@vger.kernel.org
X-Gm-Message-State: AB4q+uEYk0HXgjtq8yoGKoNRR1DoZD/xzza6D9wXWwlt9KNvD08yfen/
	xAnJ4UQFod2r72STGZtBzTC/Wyt6TEOWBNEO51Y506rvIss2Venh/I0K
X-Gm-Gg: AZFdTZc0y/wnyXRA4qo23aMU6zFqR6pIShH4Crcx/xS0mkwpwNddYZKrNDJyKRrbSvz
	Vw/WQZ7GoJbRN2aGPdT2dgoGSMwaUQJS8bQuQPAPQ1ZusgxId3azY1mdDUGACp9QISuRunBf2Wi
	cE77hpd6exST1oeKPrNNmdjcrdTxCqg/NyvcNy+rw1NxiyX7YtkZMIw5Szngk7vg9mk915yK1gl
	6AvmMDaN57ETaxceJLSknD2/S+w7IvYZd4sYgSBbf9Orb4ByegFnexYOqVXaM1hcpl4hmtftIl+
	8n/+Oi2VTNyYuAgIXQ2MoJTlCVaDLhxWdp31DImlE2uKCgDkL34NvA/YE/PGuQbKOOuq4AduOti
	WkdRpTbUdMVHVGoMNimIT5jEZZWHjTEekRN0wRu5qFf4x5pQcUBwI/5ecqZ28XQaw0OYDLKmFeC
	07h6AuNBQj+x0mwV6J6Wsmkihaxn2Ps5M6IhGrBgcl2H4I1thaXe21BHsNTwrQK90Ab89y6rSms
	wMUltAQlz9sFR3nrQdrW6tbSSjayAvnhtpI2w7tVCOwRhgFvdYuO+GXPDWsTAQcx2mZbhDlaxPO
	zeR7o6mwS+0F6oplILcnh9U7NwJeHUcx/9vYnaMRSm5YoeXxO3lQyWXKPXlTlhxCBasywMEtgG6
	rqPA+
X-Received: by 2002:a17:903:2289:b0:2ef:d99d:479b with SMTP id d9443c01a7336-2f42c545725mr52109265ad.56.1796893069237;
        Thu, 10 Dec 2026 00:57:49 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f434deb6d6sm30091985ad.56.2026.12.10.00.57.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:57:48 -0800 (PST)
Message-ID: <0f485390-98d5-4356-ab0d-21af4e7ba0d3@gmail.com>
Date: Thu, 10 Dec 2026 16:57:44 +0800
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
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
To: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
 <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <b0dc032d-fa43-4f36-86c6-117af5cdcd74@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 4:44 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +static void ma35d1_issue_pending(struct dma_chan *chan)
>> +{
> …
>> +	spin_lock_irqsave(&ch->vc.lock, flags);
>> +
>> +	if (vchan_issue_pending(&ch->vc) && !ch->desc)
>> +		ma35d1_pdma_start_desc(chan);
>> +
>> +	spin_unlock_irqrestore(&ch->vc.lock, flags);
>> +}
> …
> 
> Under which circumstances would you become interested to apply a statement
> like “guard(spinlock_irqsave)(&ch->vc.lock);”?
> https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#L642-L645
Thanks, I will use guard(spinlock_irqsave)() in ma35d1_issue_pending() 
in the next version.
> 
> Regards,
> Markus

Best Regards,
Shan-Chun

