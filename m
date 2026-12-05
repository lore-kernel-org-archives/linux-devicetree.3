Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452507;
	b=ftst5RGK9pUIo9Dvn2a2KOlKKcgbEnTcEowb6lsiWKcSSrfnHlkr2IfUqAsD8jjH6295
	 H5YRjdoRD7CQ7rdCTXGaZ9nIPaz5shE7opQVnnQqu98ift1nUIVP9xv0xwVz/d/JfoZuf
	 sO+f4f/qkDFF1QQ4bEDLKP06eiWfdz+Wn9K5UrSfPib6Ya6OUwOLvynWlWgrIBZ2hAP1k
	 55wYnh+r9TLWvNnycDXGoRijpqHwKCKDzt/ZHEUwDWtXEYLI6R1IGt0Y4i3OlrYIfEao4
	 fd3F2ldHHAcxQcRfKcaxkxPn09m5MCg9Qz9Jd1pOj7Med/eTI1tQdkIYBFDpBlO7a3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=e7BrA3j6E5+7zybC0/A5aiXDc3xlJmmsbDA2FElrt8I=;
	b=KMS6PEXmLvArlskGQHlkpz/MCz+SDwJZUIFlodJ5ipcCr1UWC5W54AVolyEBGSBFIkMa
	 LO7n1iIedZHsqGFQ17UA1ZEakfg+8qBh0Xnyl0/v1R/2Hjet5/0rM/lYY9FD0zf/kbMhj
	 p3CezeE6z6OUX2b182UK1LmrFC5q2uPCnPrUwVW8MsdyzEerrHDNema/aO4lFkuBoSLBU
	 L+gJ1N/wBgRj9XHwfSdUeihVzuYzdopQh9PkiC0f71IN47J0sIzJbb6iIUhJfCvBPUMnH
	 5G2+cVOPdbiq50sIhpD2f2/jo9YkWGnz2qYYQdyHC8ADB4bivtb9Tsh+eCkFDp7X1wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="itF/scJ1";
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A625B606A32F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 06:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A625B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itF/scJ1
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c14a204305so1118224e87.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 22:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452505; x=1797057305; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e7BrA3j6E5+7zybC0/A5aiXDc3xlJmmsbDA2FElrt8I=;
        b=itF/scJ1Wwwq//uWd/Y7jqj0OBIUNLGWACbcSuy3gNdPxBY2+e2n8PvjWdXP5nWQ/L
         YSuohNTtSANpUT5htIbWZSS6vTFrojIWEV+V6Sg4dvWa3jwwN2jc8yDU0amYYdqWR4bY
         JjFmiuWlsYLS4A0XNip4axxv3uiNx4HbGygtmlNWEgDA6RfItyWx5tla3FWVq9W/MSaB
         PrELF7vzZ8IGB4sK9hhqQQWYRKuuG0CdTuDpbk3flidTaWtIvA2+ljcZnEza+VnHVc5l
         l1FM6AGDpeguBm47M6nLxYePPDGCHATLoasqahcvJA+Lwws2m2/Cq+RQvv4ZHGrNpQ7K
         LaJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452505; x=1797057305;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7BrA3j6E5+7zybC0/A5aiXDc3xlJmmsbDA2FElrt8I=;
        b=RxAif56imP91yY5C/VMe9dGmAagqMfDobL/eUMKEtPhGoqkFcyIZsqfQCobh2S3FQx
         tmVFxzedGeThweK6UUKa6G5fkSMXduf1h+hl3m21q5Aa6sbiXLlC0K7ppL/NGnTwh+xI
         hI+vDx9h5Cz48rsgoHxR+6ABN5tEV1dqSKNPRyDPmMIiCbkR8mLzdKScELgLW2lrnjja
         wtDLvftF3BhON1IVM7NHiEKwVdLAssxvNsDWsCRAHLKcRHhT3NmbrSFk6TBZDnDB5KT9
         d4r5pv0+NwFSCpDSsfqZdGVokfAcTg5jhpXlUrix3IQTg+SYapgyI15bkg2QshCe8KFc
         PqyA==
X-Forwarded-Encrypted: i=1; AL+hErETnUEeyg+NlPYLGO6w8dm1hxKG8PHmoirAAnH0mBjDlmVF/dmiOlQqECJ3uXy3pheJdl+ymIjWivga@vger.kernel.org
X-Gm-Message-State: AB4q+uHDtW+L3PwCulb/54MUVJJDuWzLpR+xJv2ihbLc/FL5ei2EqwT4
	BQSIFtURvBS8WmS0KGOrTmLi2qdqyqCuFkhtJORiII+2K0kBW/cr4A+H
X-Gm-Gg: AZFdTZdTuFySRdrXIwnKy2XEncLflOXMwLOB7Dxf4NlvABVjF0tSdSVUSThNYOfffnk
	IabHc6vLnE0psPPeusNITnbJSKYfRUcUNnLtB2crrkmZ+2T1IjKxohOTwYHoZdRS/gZ5D5xO8ru
	CHAFj6LEobdw3YnW0yCcW/UVfIrhvhfHIXddUg/M2XgMHYfLrKRb7nang3cwE7bAAiAsxjIKJkl
	560kyVuq8WUUh1egwcmydZz9KabUmep5kahFharM2tmR8WZC+exA2Fm0ofavi6Uqez6tn9Vj7ED
	VBvc82uELje2tMCqDItR9LElrr/szEU6OHVrzy7X8aTEVZvewgcfBQwU/HxMcKXVYWgiKz5ECQY
	YdDubPD2+WhlOdHCoCV+iCw4OrxibuG/eoHGvCUTFS/UTW5ykoVhHLb4cvBdVIYjHVR7TkxIgQd
	a7cbhCxTIAEhH7mt6rfwJAgUsaLHjO4ebGHyugNVJJZzSLubKNmRh+yOcqYJjhsXbcnk+I17epr
	ItbKCETFkagtBx3v4oY8XEQ5QuiJn42DHhYJA3xg4bu5HHcYtBAEIwzqoFBa8woSj5ntFIFNcVH
	B0lsG/1iT/vv5RK2+NCxq3NgMfpHJjZfRVjOZKOXCHaveAVMlDf0kig=
X-Received: by 2002:a05:6512:2381:b0:5bf:d000:bca3 with SMTP id 2adb3069b0e04-5c3861b0035mr978865e87.49.1796452504703;
        Fri, 04 Dec 2026 22:35:04 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a691esm1245338e87.2.2026.12.04.22.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:04 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v5 2/3] net: mdio: Add Cortina CS7542 bus controller
In-Reply-To: <179644615714.3146.7992850630581806957@kernel.org>
References: <20261204-b4-cs7542-mdio-v5-2-c9b9b51bf58d@gmail.com>
 <179644615714.3146.7992850630581806957@kernel.org>
Date: Sat, 05 Dec 2026 09:34:53 +0300
Message-ID: <179645249338.5.18151925024678829415@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks for the review. The v6 draft uses a 6–20 us timer window for
the polls. The immediate first read and the 10 ms timeout remain in
place. The polling tests and ARM built-in and module builds passed.

The binding now rejects clock-frequency. The new schema validates the
Almond+ DTB and rejects it with clock-frequency added. The driver still
uses the firmware's prescaler and enables the APB input. The APB clock
source is measured, but the divisor encoding is still unknown, so a
rate check based on a guessed formula would be misleading.

The SDK's control register describes START and DONE. I found no
documented idle status or abort command, and have no hardware evidence
for a late completion being attributed to a subsequent transaction.
The draft continues to report a timeout directly, as discussed in the
earlier review.

pw-bot: cr

