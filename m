Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898072;
	b=YfXUbQBMjJI4LeNI4jym32Az+Bd0rRwq9Df5afghfMdMseFQUStn12XqCCwSYwdLcgws
	 5mouDzNOIKqFJ5W581Hgc1JuHIAmMqQLzQUOMTSO6zL9lFBm6I3VXFmpBGEDRsEGKe/Z2
	 KP1VltG7/YbGuWIWgTuwkjw84RgsD4Wz4eedogjutlm1OUXw1+Qn7HITm6+ky++mq7O0p
	 6yxQhG0qxADAUsTBI4N4jsD4RpqResoTYgFFO0e5Z2Y30jJ1tbSUptawE9e0nNQ3yqXbS
	 2IcplIkhcawBhWKMS0BcAauV5jfqPPU2Tn5Yg8F2jCexiyx7rRXy67GQFolVx8cjjgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
	b=cTDr+5A96Wf+NGRSRUHy3LS7wyEXFfe8w553NVAhkOfhIY3Qkkb/foxLKnodPNrRS3RV
	 XIGdJ0YLoXIdHY5w7nbagQLsES9zDBDMtBYetItQm6RQwZVim6ENLRKZzfw0zodkrZNLH
	 GhEMpzUWbtFoINN/VD9G2vWGEiDAyhz/Ka6EIpZqUsBcAdw9fdkKIhi79xfrECj+dnHV6
	 +gdavsPCWDjdbMW083UTKEGIUrrijx/2oi1r8d88aDedRYpLVyMpNKCp1mj1GQFvUDcZ2
	 AOyji0LyFs1Xq/NemZKjQE5vd35/shf4bfsijeG+4LWFaxzP2w6GKmBFeETXmIZU8LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=jjyf8Ks+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE98B606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE98B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=jjyf8Ks+
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so669489c88.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:21:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796898071; cv=none;
        d=google.com; s=arc-20260327;
        b=aq+Y6y4Q9iIEPUd52Jwyyw2PILKrggiCcLpzvUY1KUiRwLgqJuU91jP1FZ/hunPF/S
         euI2bknaCM0rZtpiOsqMUZ/GO3aKSah0Web6ZioVOo3kOvuBFKxIb86KkJ3vwT6ksgIL
         XXH9SlwlSQu729fzg1Ui8SSpgnMbkoc6VKniyve5pp5eGQe1xlu/dYzrXOcs2WnqtdmW
         blsa0Ow2edtrhnM3Ql/m6cBSpFfWAGpNABPmZw/BWN+EeZvpqQVRgHi0Mmj/i9Y0yR8b
         xBt98YsoKXjsltCHHQlRKgRZncZtHeG00JcNgM6ohTE84/RQP7fZhZdpVxI6CGwJtygc
         5r+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        fh=Mkbyii/6vs2FnfPjyGcgsykkrhMawPyaiRT6/hLOSQE=;
        b=A4/zTPYt3Shkm25wSrjdcx7AvJPZ+pFp1g8JYUvhp9naUmYKdya2Zi7YIX2CpmWYpm
         wfy4FwxhvkiZJsT2aLpnlQ/Ka5NzX+GoY9cozU4EaIlzPCOuLaMZPzu+EKVPANL8NdeT
         MrPFxhTZ3/qrpXXHxXbonMG3c3l3zIxz350OmuuHNfnRbDJfwbMyuUBeOJrdofHkTNSK
         57N6lbfV+Srgl1safTbG1T8ncbExDPEA/aksmEVRoMnapNCG8UlrOszYhQP1k2rs+zor
         rTiB001xnRc7P+mnmUyXExIeVeWBorHis37by4EVucAwbBpsdTyd6ULVPMSy/2RB3lMY
         nBoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796898071; x=1797502871; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        b=jjyf8Ks+VwnjXOTNGK97PghL6d1PZgl5tHXdSP7gvg9l+WYMLEqPRDDBDBsf9km6VM
         eMCxS7dJgA/X8ZxnXeaKp3W41qTPNjeLNI/zPRVO1G215vHY/p8MIJsf9JvNpkG2zW7S
         iEwGy4uRN5QOJl9fu0ReauQJ5NaU6jWsDhIOk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898071; x=1797502871;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        b=ynOsdgpyMRnv5NZ0HXFUYegQ1ycTJ84IXdpQOVz6fQ4K2St2uwYr7x1mRlwsm5BbRi
         B6V5Euj3bivZVNltwvNyeKfEqaDu5tnzcwzGog2G/GLcllJesWEAui1U8AKH6TCUuNOV
         oxGhmWzdi0Me6LQUhbqjEyg8/OEguAB2xY58U2/JvaLLC3kWtekb/p/1+8gmumRtVDyg
         cc4Y45LTwcWuDXu6qmfT7yCMwnYGWpFUbSOEv5yaVf9c9AJVStm1x3huE3riBCn7bgOy
         BYdQqjw1f65H0X+8eQtLeKGNGH2BtcUI9oPm9DrYvJpnHkUtM7xw8bybqSwCtn58vB1y
         fDkg==
X-Forwarded-Encrypted: i=1; AL+hErFhT+tJLfJ2ZcWec0vVK8nM0h2q9kItdoualDcgAS31abR12AA1xt3rs0PMLFK9PfVRNA8ILlWgjJPP@vger.kernel.org
X-Gm-Message-State: APuU4Z9+r6VKKgGw9hlCHM4miRdHXH0ZvhXkM1gD/a1km4JzAr80Azo4
	ldTo0XRdgKMp/r1u7WyfYXLLJZKsAu21ObDLkz6Q1bEmxDgiH6XO2YE/1ynMGjv0qSX/sV2nzHu
	m4lwyghrKVfKI3wHNjBhnso1dr3PjFU/u1i75YGgHow==
X-Gm-Gg: AZFdTZdQrPJ3qIIpzjlc9CeDgoRCGbOQ9mCj8dxUNONm6pvmwkk9vlMPk4eKvZvEaNq
	Qb2JyQ4abibHTYR5EhJolvFRTwUmYI5WBLYKNpGCkGKRcYK9jF3rRbk4l5SijnjWkrQY+TI440w
	5BZmp8b4ElIOFnSDJ7XgMxCezT8E+1UB/WogXxvtYlBUBeyjx84acEBPm7rKI59K8lk+QJYUdXs
	BBEtPgqX0R/B5P1X76GfkDnOLbpZnXz+QmuLSMij2SZtzfoZzZz9kQPqD2A65H032hG2KoAyoHn
	/syFHzVol7W1JlSHc+TlHyT0VKoANOYf+PmdZ2vIQ4P91CjYB4KQeagOAvhHgE6FezYkW7hTk2B
	jgcXaQRZ5tR8gDJyLhe1P8SfoIA5G7yAsnI2gQA==
X-Received: by 2002:a05:7022:1309:b0:1b5:2988:eba7 with SMTP id
 a92af1059eb24-1b5fe895817mr4427789c88.41.1796898070762; Thu, 10 Dec 2026
 02:21:10 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210085155.7-1-emfox@debian.org> <20261210085155.7-3-emfox@debian.org>
 <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com> <0ba9bac6e03da2006cec7bc55a10f510@debian.org>
In-Reply-To: <0ba9bac6e03da2006cec7bc55a10f510@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Thu, 10 Dec 2026 19:20:58 +0900
X-Gm-Features: Aa3M54oygJN5X1EpADft9yb1bEHgF3URkEOLXxdu7H_fWH8pURnnHem7rbTcsBo
Message-ID: <CAFr9PXnyeZ5fb_jjP--6XTSK7ut6M3D5KWjMUSAcqb22sQ8aEg@mail.gmail.com>
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
To: emfox@debian.org
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Thu, 10 Dec 2026 at 18:16, <emfox@debian.org> wrote:
>So it is the same watchdog rather than a second one.

I have a feeling you'll have a few things that are the same in the
same block as the uart, wdt etc.
It seems like they took the same template for that block of "low speed
peripherals" and copy and pasted into multiple generations.
The weird register spacing seems to be because it originally comes
from an 8051 design. You might even have an 8051 in there :).

Cheers,

Daniel
