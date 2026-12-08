Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715658;
	b=5crhqEsqyCggTKyTZajZHZC382iF1bt3lwLhm7973fSflh3IqFS1bJ8RrP7tMxdWU8ho
	 3eRPFD/qmd2/fPRGDkncdNQvFCktSaLH6T3pdhrtLkUjpG5lQ60i3qxZTu67e9YQ4QcB1
	 xHG3Tk3lKfDAEgywfNTAKp6PEXR4ssDWYNZwEZnUnjTVtzmQ8ubRxxaqXlW8mAmq9O3V1
	 N/0mXlDxHaLRhcf580yciIzF0zev/BIyZF714CWmDfPGnMnPCh82DB5P2Q5MsH5QVwh9w
	 5pwsVFA06SGiQuj2o/twDntsIpExVA6fNmW/Pq5vH6nrLFOer+5uRANwTVwWCJ+YF+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
	b=GoWjUp7nZgQc+Z9H7CRpCUSVHNyZ4oKRzgTPmFvh2Glh9rYN7JcNBw2RjikcMAMivvXs
	 wE9wFGmKGEpIdwu47YnPzglKWYuhF57lvthCpYEKC3LkRqZEUKzQlKfvc3s1xTOYXtwNy
	 EiXpV/ncJxN+F1AC9BdFAzo05OvIAZCh2+1M12bED1EtylulkEiFK0ZReT0FMVCLg12yz
	 LP8/DVDkouvPEnqtANabMamLC+JFnVBCS0H+l/T2uqNk+0OjLmhS5C1V1NQB8eto0FuTe
	 +SkfddrLyosHFlKxnYgT02YdOpglj+NgkR1X5b7/JcLiR9L/EDcW4GsKDvoaqb8YSBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/q3WCEq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F688606A33E
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 07:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F688606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/q3WCEq
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b10d24345dso34772307b3.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 23:40:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715657; cv=none;
        d=google.com; s=arc-20260327;
        b=d6tmMuh00T9vBWtEhGKYVAAVzHohahkbVrbzKtxbQyghT8kKh2nLRrHkUdULXr20qJ
         vLqs/2V9AnGO2GmKAFzeSTtuOALfhBG00bWVyzAfv5r1ulowpRqPVxd4enZu2eISWbKS
         s0ITlLniClZF5kEjsKDPCuIVcEukFu5GHy4PF154jr034bZILyOtSWCc1WqlaUPgB13N
         I0wU4eZO5mTAzWCchCYODRdrJKxXNUZ9/oNXA0g48GcyMRQInVB8HZJUJFL30WRJICHp
         +b4+sxjQCCm4xmqjyOZxyGHbyOQdOMyT2GCB/jzsqCk9Hb/48Z59BKzHJqy9Ro4DO71G
         HNUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        fh=lV2w+U8FNc2cgznQzIDFFbqwk4Qai7Wf5gmvxXYquIs=;
        b=K5PLum4fQm0C7/gDvnDReiEFkTd77LlIj8q1CHyVVvApOkzHdUEtArPVIdyY7zq54l
         phWHBLB/82Sv+lO7lOZOpGic9qiI9tm+L09x8o3v+4WQ5maBQ/aXHxOEpTyYRZHlU8Sf
         NO6Z882PCe79w7HeuivVYTmr8NGrBmMU9nEFGZJxFjkzKLr6Ac1rGaTGc4u6YpzSBMtU
         YwL9yz1PAPUdLswUcb3rWHP9PLEJi7cI42C7zQYWTqmOf3SmqyUUWC4+WCvfgsP2a9cl
         FBsKiFzkVgXPviDl5XJnzbw0Bgak0wwKlt6lYYqBuQz0xui8K3EB1Axwvn1pc17TbB7T
         bZpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715657; x=1797320457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        b=X/q3WCEqJ93XrSGBsUAgeFamTH3F6rRim2kEjGTet2ktMvUrkKho/dB6kBD43d5awX
         iZn1tgJrueB+KHvRqym+Qdtl24hZ2m4hLFJpf/tO/v5rrP8rUsNRR92fzmakA1Z/XQa1
         oSgzWZiErTBTJnetfz5S9i6CWelU2GFRZRqxjXAjih4F4jCXkP4nlpO2MvIV7/304B6y
         y72SWmJHeYxnww4qOAU6QyZ1waE+DgtONhYXIALmpD48Be13ybN9b6P1LzhrvMc+V/+T
         2AOBUpFDSCFYyMfoTMggxt06/PVeM/xJh1MUDD8FBaD+iuvL7J6zhQPnvta89JJCHWuF
         E9MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715657; x=1797320457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elVktcMejxlaSYfoYYkQ1zitClq+T2NjjHl0KdjQC9w=;
        b=CWXwq2ogy46mqEZfYM5m0LYZ+/EGHnrIEhc4L9Lr1/GK8R9ql3pGPpZ4jAeVDpa8hy
         C+va8BUUa6ksn2Z+/4FxA71bmInrhoaAKQ0hd3iOFHaU6d0f/QZYiqdVHB5/ltP0avLD
         uadbrvqk95H1n3JQQc1fnDoe5B6hTYxjTHVRc6tYOaRO2B5bzTMGYtR2iPp3UGqTfeU7
         1CRPJka8G/nBIIUshMV4XaJuReD96IO7K65L9H2aFux6AvZJqyNg7lIToI9MAmzh1/8a
         YaXs5jPnDrNMjUtq94g7rgUD+iOLp4f4hYq2GHwwNFzbCLpng0VW+jawLaLzQ4RWqchK
         BctA==
X-Forwarded-Encrypted: i=1; AL+hErEm3GesZJi491SgZe6G9TyhpI2cqEjNSfmoYtio+idT6rGjeyQNdXViu6qzMkevHqqU7Kf8FNq7SXNi@vger.kernel.org
X-Gm-Message-State: AB4q+uHHzPQBKp8LRji1tvUrYVf9L3UxXiNm3fiwMVPyuHeQen07oSvm
	dY8g8085/Nx4SN9+uXa3mN3O0sSdmLW5EpVxEUNk4WMXz1/etGtQNFhVhQWNZuqxS1mHMhdGHeV
	/hilEpTS86hOJ8Qm1p3LvP/EooEruEO4=
X-Gm-Gg: AZFdTZcTHS3eqe1p7dc2YK8ki5jFkq1DSBiXVZOTbYMMnsSnBrSV6p0g17+nzAR6MEa
	cnFq1IkSJHzv6qmhzBnFXoPZsgf+ecEOJ//H209Q+WDJA+UV96qyqq5tQVEgjAmFyvgPQkuZh7Q
	zaXC2eFL1QaLHgtUay1qB5ydnZPIoUKWMyHtFrz7+Q0M36Q0+OtmMXGfVQTl3gFKa57A6N5aBzO
	moHV6b3c0KCZiz46NkT2EAD98+qLsr7qLqSeRu1gxUy0iZjcA8hVI2M9yC94stN7AiwAqtfjhrI
	SwB1BQRzYXhWTdrdn462BsQsyCJG7TpSkU6hXDsNlR+rc+cftrfRQWdrtwQVwR4io8BMUp7axq6
	OvjKiurXgpx+DYM5i/yabBWUF3buRn4aKj6Oev9o5Eu4ye5oibdB8UN19M55dljPWd2UmvRRw1s
	BZvP/Qf94iD+vYc9GfrJiaZ6dfSw==
X-Received: by 2002:a05:690c:7205:b0:8b5:cc63:8114 with SMTP id
 00721157ae682-8b660d4bd4bmr61234157b3.32.1796715657076; Mon, 07 Dec 2026
 23:40:57 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com> <20261207-untrimmed-justice-525cc8fe8bed@spud>
In-Reply-To: <20261207-untrimmed-justice-525cc8fe8bed@spud>
From: Michael Reeves <michael.reeves077@gmail.com>
Date: Tue, 8 Dec 2026 18:40:45 +1100
X-Gm-Features: Aa3M54qKY9b2czTLNcpJFDyqnUoNm5o7WwSeyTsBO5B1cauj8yr8iNjH3lE_avM
Message-ID: <CANpmGNsQdrXprW226x5-kJAuZV-GwvrCaeuZD2fy1ZCB5LdXmg@mail.gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID transport
To: Conor Dooley <conor@kernel.org>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Tue, Dec 8, 2026 at 6:35=E2=80=AFAM Conor Dooley <conor@kernel.org> wrot=
e:
> I'm curious here, where is the actual variance seen here?
> e.g. what causes a, for example, t8122-dockchannel-hid to see both trackp=
ads
> with STM and without? Different SKUs of the laptop?

Yes, it depends on the laptop model/SKU. Specifically, whether the SKU
has a haptic touch trackpad (exposes STM and found in MacBook Air,
MacBook Pro) or traditional trackpad (does not expose STM and found in
MacBook Neo).

So, the SoC alone (i.e. t8122) isn't enough to tell, because it is a
device external to the SoC and Apple could pair any SoC with any
trackpad depending on what they want to do.

Their current lineup pairs less performant SoCs with the "cheap"
(non-STM) trackpad and more performant SoCs with the haptic (STM)
trackpad for business reasons, but this is just a heuristic and not
reliable enough, as a discussed by me with Krzysztof [1] and Yureka
with Rob [2].

[1] https://lore.kernel.org/all/CANpmGNufv4_PM=3D1D1E-KRNQOuCPj8k+sGUJ1Y2Hk=
kAtoSuL0Ow@mail.gmail.com/
[2] https://lore.kernel.org/asahi/20260925-apple-mtp-keyboard-final-v4-0-30=
4c267518f4@gmail.com/T/#mc53edc016ef1484c18e217b941b927bbf86f2cea

Thanks,
Michael
