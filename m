Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455807;
	b=m0nPTk55IW1c4qou7H4EGrjQrWM2sATMG8611y0zLkCuahiF4tqfn1xGaZSKv71EC/70
	 fb0AWCiGDvz1cVoqDKP7lWcoZNOzRjgF9yasZtUsA4nKktRSngtOWbmyG+0PWvJCLjSsE
	 mX6JTo4isCTqkTtQJ+aBM6jyCp1HXhJfDBTkwaNXIzP9KqHLxdnsaaBuUynJ++08JdtYF
	 x7c3rKPgnL525NmXr7NlsSIg+ngTg/hj3dy0Ee3Dbh85Bsk2pYrlfPnn2isWO9brvVZsF
	 /Lt5M3z4NxH4TOxsPE9tiP7zagSxcKMxBLbylEFK2Q7oTLFsMjE1AW3o+GTNffh8aOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
	b=Z3a+9w+8ZUQaCYJetDQCLXCM7LB9RsZPxgDq8oDQxvB8ytiLJ8Z6xawFXghpv0TP45du
	 Q68nDFNkTA+TGYn3G5LcYhdsaBaK68Dk0heTi5f2BxTTrlSDjOWlvP6F+tbZvkm/Xj8wq
	 zX3t6ZZbC+v/XIq7dDbCtZeLLILYCiDOpRv0uM47va099d1bm2/yLL4SNUB5wVDex1e3W
	 k/Tk7NXU1TfxvK/MPz5b8uHtmcNeHBvAOvOwaDKWwD8+FYwuEP3DMjSGlc8SM1DZH3MQh
	 tLw5ioeE5mpRRuIHzCKuGJ1aNTk6/rpdtmbB/7aDtZT+sO6zuYtabejiQ2fs//P/Rvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nli2cuZw;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DCB606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DCB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nli2cuZw
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so9354a12.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455805; x=1798060605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=nli2cuZwirouNx5dlPb7V9w4LjevTWD+DX4g/aFFRikQetxbwLTlKdTL/pMq4uObfC
         irDj/5m6a8Z+o382EjrDy3HtHO4LT8NCr9XP6/snpwPD/mhGkW1QSSoCTVDM/tfxLo98
         j8GR0mFN+XJ9c1av9oSbxjpi3LEjYuFyaX6UmBU1gzHK+wC1hqieeeFYZ6vjjrt8Vipo
         D7JAcgxm45JdWM74xH6fHP50/AeRNzlmuUyNYoVtvj7BccNbFmyKpevTlta1F/9J/Eg1
         9fmSjoI8069SBHRn2T4mKWjIxSgf0u4h1ID6Q0BLshlP+1FMuDG0YTjq3/DBL18oBQir
         WhLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455805; x=1798060605;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=sy0L77s2yQmzKFada3TVpm/WrpDIhRWKhlu5oPClTHqWW1IPo9HLD9aR5/bDB5ZDOi
         yd0MZ7lR6PdpNGRQNPVY8GOy0He73yB6gz58o+D2mkhWIBwrKXsV9uM8S/OiuSWTpM7j
         n4l6Zm0MzY2YesVPYjAv95i9JJFAsc6bBM+oGl++K4Iey+1KYk53E2m3WVVq2gEgcybr
         XGP2AO0TU7gUvrtit/e5kEW0hB/3Afehwl0l9ebVPN4Mq3fkPW1Dvbqf6D8W2DHmwrIC
         QMeTn22BwX2D2v41kQXOjt9Il76Pib6Lsooo9usENdjtd8/MWVzJlV8Qxdggd90g9dVW
         X2uA==
X-Forwarded-Encrypted: i=1; AL+hErEd99a1ys69WJCm/PgwovYFLc2ikyPGD0CW5nGWJh/h0uzMlB1sJsxIuXmirU6aDQU0ZRyR9+d/FoOj@vger.kernel.org
X-Gm-Message-State: AB4q+uGmlW68CbtOo36I1lgNZkD3trT/L4OOBWGCyOt1bIBkGRPn46ar
	8XcrdoQAz+BV7GAHam6D2QLzfRt1P84f2sgZd73/BTjXFNERWQNQNQGn
X-Gm-Gg: AZFdTZeO9FHo8w52RqLVkCqhCJcQEZ5plGosiT7t29MrBCnkn7e+AF8GWdDIhAoj1nv
	gXkI5ebqFR04z3b28UVULUjGROF9r4EXeUlpTPVDY0FVBxUP5aSM6s9YBlqMSmOI8N3lIcjBdFg
	EC8xBtvEXSBF4kskp/9vWV112ohZsfkEfSx9Q9n6ULDTKI5TmdVVBNkCNPORiaP/sxxoR/WKfbH
	tpGDpKiBDO/1BPmStgb2iGg5YSdnXVRkh8Aj3lCrPYhdwsjCQMt/Oa1IDyrRmGIFVwCy54Vtww6
	DsnfUGsAdLlLlCc80XJrzKKlv3shHBxDNLbPXfGl70vzCEkS4dVBi4tAovPg7K0p4CYJbF/0U3a
	tLxaWR1+XpNKA/pbqBZFds6iyhYQwxgQLWU5Qkzkbpf+nhVN3usXz4Ak1WwThs+N0O1ZxsypwVm
	0ETQn9auaLlEXSDdNooexkJpCUUo0g5o+i/i63XTZtUwHU0z//vDQVQ/OE7ZrXQtNeCjnmGaFi5
	hPw4TDF/IVc1j6X1ouXpH4wcrFxaQIENFGhvlisuQVniuFgK4ARh/5OCiBirvcUyiYLD7Z1JU8C
	cA8qho6SVzZh0nrLJL48IuekP0mlNTCn3NG7BBJBkox0XqFh
X-Received: by 2002:a05:6402:1ed5:b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6c95e0c462dmr2609217a12.1.1797455804448;
        Wed, 16 Dec 2026 13:16:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650fc9sm2297661a12.11.2026.12.16.13.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	arend.vanspriel@broadcom.com,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	william.zhang@broadcom.com,
	anand.gore@broadcom.com,
	kursad.oney@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Wed, 16 Dec 2026 22:16:39 +0100
Message-ID: <20261216211639.224928-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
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

Hi Jie,

On Tue, 15 Dec 2026 23:25:49 -0800, Jie Feng wrote:
> Doesn't make sense to have two people send it. You can add my
> signed-off-by for the patches I put on openwrt.

Thanks. Then I keep sending the bcma series (v2 is [1]). In v3 I add

  Co-developed-by: Ho Jie Feng <hjf3108@gmail.com>
  Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

to the patches that overlap with yours on OpenWrt:

  01 dt-bindings: bus: Convert brcm,bus-axi to DT schema
  02 dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  04 bcma: Translate core addresses through the bus ranges
  05 bcma: scan: Fix core revisions of 128 and above
  06 bcma: scan: Skip cores with slave port at address 0

If you want to be the author of one of them instead, tell me.

Could you test v3 on your RT-AX55? A Tested-by from a second board
would help, I only have the RT-AX56U.

One open point is the compatible: you use brcm,bcm6755-wlan-bus-axi, I
use brcm,bcm47622-wlan-axi, like the bcm47622.dtsi. I keep bcm47622
unless the DT maintainers want it different. Is this fine for you?

[1] https://lore.kernel.org/all/20261215223908.177979-1-wafgo01@gmail.com/

Thanks,
Wadim
