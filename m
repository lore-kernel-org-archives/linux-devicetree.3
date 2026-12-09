Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853910;
	b=tfmBMVoT6Q+65lqcjyWw1YKaPgyF8a/RAfVOmLzq/lj5jUNlsptg6qINwmKSsMlVZFp9
	 3+govHin0c0xHReSez9S/itUSorgpLjR5BUNxWGwy4iBufYnc/u1it6z7nQhSPzggmWn6
	 +CRDGn6qy7MGJZD68z07qnZ6iCShvK9YfDwFGFcqBX9fsLueoYUA1gPvARC0xGrIxdcT0
	 wkg9F2XjRKawRyOtLwkMd9NJ++6ZebDz600c066r1/Jbyy5u6umcgKjSdQvCkIxXS+MHn
	 ZIywbbMJYG2GbpyA3WsBTVsg+IFtHvkVofGhcNlrzXHeFAarT1mjHjFuWOnG1EDgF1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
	b=W6W+IEaCBzJtMt2FeFtAJVttsPAihSKkrtGgFEedVddbx1y53Dr9DJ5smprtqM/esq2/
	 Avr9hw+iUP2NRla7t22PQHFkbyCOj+HIueAf4v0NkQLHccrFtRf/Rm3p29ctbD774QD4F
	 ulAAHNgO7eSdy5fGx8ZdZLA5+vojPJJZGQChoWRBjB3MMR1BKTgVywJsg92Czw5xcn63E
	 cT8lWB47+/Zc6DWif6N0T/gaLe1aYOG86ns8efpm9lppPZK5G755J4uuCUYG89OXyBqIS
	 gNMFZgoXBhW9ARlafSlJMFsEUy24hmof6zpsGu3UD+GiHdHTZPHSPdlF/2F1uJNlV3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv9W6FPF;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180C4606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 180C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv9W6FPF
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so2375058a12.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853908; x=1797458708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
        b=kv9W6FPF88cWY2T3H5mA37UWVI7+SKHnoVhhViEEyI03p+UCaXdExLpWmyMz+LU4Y4
         rjDp9dzEmyRjSrYLO8XrM1ZqmAthcIOK7bHkZYxkMHFhGQ8HsQMw8W2D83YVsOOwnO8i
         AbdFzNKCW6kgzOKY08GecGY3W5fVcnf+pNgNxcB0UfZtT5WqARyD8lMZErSCQQb5rgdG
         YMRRAaDWGqa5Q+aZGO2KzOkqeeqtKFVhV/Nso/KlrzueHkQUox1xZRbYbI1NSL+l+y+P
         H5JVQwfIefiJfxk892cV2AzwuhSh+c7gtZtb8nqyTVjYJBMbQW8MWFl2Z4vZY90kn3br
         u9Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853908; x=1797458708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dM2l2shTlI0blbJFUJAmcOE9IQ+RJOEBYHAtUNZVkls=;
        b=FwGjAkXvlavhEfAOqyDXXDAKeQBGEyfY54opfbCAAeIjFpvPHoW1Gw6UJspmVwZZO0
         gJBOEN7BNxbCvjbgvlcShXEtl04oDpp9R3Q+we1YSKw4w/VVbnITZf6RCBPwLO2jAgk8
         wzE9aoOngoM1ir+Pj/ITSHwkT+LTuPjgXFTHgEjk9eRLqCgpMoHHCij8WJhGbI4gnUYN
         Ww6PQiXifOHGCLyrjhAA9ZWZtIgfVL6vIrqUj2PcRqSzbHdu6xT621Mw7iA0iXj5UZNr
         yy8tSpPu8Tl28upqfItZpYdKDpE3AfBvmzMljMrumN0KqQrYSvKhVWXrTPyA2v90LPcn
         CRsA==
X-Forwarded-Encrypted: i=1; AL+hErHDzR/VUf7jlykiynplfCL6sdzFDrjEXR7n+lEtferr3t/EdmAD8MNCoCmysyFB8YE5h85tzdYwigzx@vger.kernel.org
X-Gm-Message-State: AB4q+uGbB7GQMFG7kKxnlpRaoH/BBqykmcQpQHOSrAnJdfjXbGMgQqyt
	O/HkKsLlGg7KQbi4dQfuwQqv/A8gxIYBMW21D+o3VzVoBaq2Yko0FGGQ
X-Gm-Gg: AZFdTZfzjgWkd0rNZ2rWpXK72994+fFR8xi70KFLb18T7o56/ljVtnSXh5z+8UpQapi
	4tKcbj7UggAw1zXv271ULt4eYUgOBfcKdhb/B6TktBGdQ6KalTB/cde89YC1u/37H6HOx38CxB0
	sJau6NzDeSbSmtA9EUiiTPigl3usTv34BDf4Nmd7YoU08Qr0T1uxTVjlJ/CANFpZekTglTKJcuh
	+YPrycyzUOsgxOFoxYsXGiIvwNJL8jyZNDYA+qulAF1Bk80zo7SXHqgpS7zR2B5vbgpUWv1wugB
	D79g+HrK5f0is11wbBWbT+hkdx7p7o9zq/0BV9twT+qOJVjzwtOKpZCZzjXJ0kAsXnGBX+6TkgP
	tnZB0k+aikeoI8pP93MTezTpEjmkijZhkNi64223B/LirMctzkiT/W01gJyHtlv48eJya/aUqxe
	rlGKoHq/frKtALIBig7MRuZ9bqsIQFAvyEr+73XndHPEeuSjPA90R95hWbG4gydxJz20Nhyll6s
	/Nzxe6QbBkKI1cBA9F5N95tiiAa+cUvcJRQ9bdQYMen461Bq4ErREAk+majA9DrCZ9gNsJojS6B
	SWpaJMn0ts6XWQF4Hj2lgVUCaV1/Ixz98JnlQ10VhOjZTFFL4nYkCbwgZOW6rygF3DBuyfHZw9g
	=
X-Received: by 2002:a05:6402:f:b0:6bb:9224:d502 with SMTP id 4fb4d7f45d1cf-6be65e5a7b3mr1817986a12.37.1796853908516;
        Wed, 09 Dec 2026 14:05:08 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6cafc0ebsm1118259a12.21.2026.12.09.14.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:05:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 23:04:57 +0100
Message-ID: <20261209220501.433663-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7EHJEoXvEALrLZ4u_O8zTR4xXpTD6dDpKmF748qbBGJ3Q@mail.gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-4-wafgo01@gmail.com> <CAHi4H7EHJEoXvEALrLZ4u_O8zTR4xXpTD6dDpKmF748qbBGJ3Q@mail.gmail.com>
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

Hi William,

On Wed, Dec 9, 2026 at 08:51:57AM -0800, William Zhang wrote:
> Sorry for the late response but 6755 is the same chip family as 47622,
>  I suggest we don't create new entry for 6755 separately.
> Can we update the existing 47622 entry and would the following work?
>           - enum:
>               - asus,rt-ax56u
>               - brcm,bcm947622
>           - enum:
>               - brcm,bcm6755
>               - brcm,bcm47622
>           - const: brcm,bcmbca

Yes, this works. I will do it like this in v4. The board compatible
becomes "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca". I checked that
nothing in the kernel matches on the "brcm,bcm47622" root compatible.

dt_binding_check and dtbs_check are clean with it. Because the binding
changes, I will drop Conor's Ack on this patch.

Thanks,
Wadim
