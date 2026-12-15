Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325360;
	b=pCDPr/dixA1NtUCcUxf16hamkA5mttQ0nok7LdH0byMDsqz715riU5sGP5CtYQZktMyH
	 SU+pTkVxM7TvFLXy3dn5i8V+zssozgcp87uYJZhzQdv+7KNtEamNW7A909O2XEhkDBz2m
	 BsFLlwuqWzQlYHMyVpzg41NzKmKZ6yFuGoW9FyQgDM7WhDd+sgLWYTGRkMZsCsGC/LqQD
	 hskYMPCdnpeeyTkD9lIG9wUUj4S+WAU5s6zOpfHvqIwCk9jvIxjSQzYY5NZ7rdbhqNvNr
	 aZT4OXBu+vfjDTySljbuPRXSf8k93OviaFb/RohjNxb8xgLdfY1xiZ7Rr8+6cPjDC8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KittVeBElIUAGmK1ARQlcEohnicHvgJ8EKvX/iuuJAo=;
	b=mWg7ScVBl6C6mEwLM3/HrWqLl2CSBrWd8a8lTZNvP6LhqfS5cJ0hJr3roS6zWw/XMGe1
	 1v284CVlddZ8THdFqVR7/PP5/G1jjS/44jrCHJA0sTbvR5C+LgYE/3UwJ9ehn8aua3UIW
	 t0ZVHAGvWT5ZAUrX36JfTYLBG7v4z8GA2jHvPCJwBU8Thx6f8oWg06VeowdjO36ibgyuj
	 y1mA0Zqg5x+cyecVNuWodO2auDOL4wZ8Fz2zIOevcM+qCIK5q31Kd/LDtX05rdQ4qxws0
	 P21jy4mS6qgApk/EDv8c5Vxeu04QSDykGiW7ngZvLADeu8lL6f95m/XTIfr1Oka3teQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNrbVv7z;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FFF606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNrbVv7z
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c52748f6330so80861166b.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325359; x=1797930159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KittVeBElIUAGmK1ARQlcEohnicHvgJ8EKvX/iuuJAo=;
        b=eNrbVv7zzMHEkaTQs7fAAe/Y/5jBMHXeYfWLKUsJKt4Bu5eFIMcdsBWWtpejCBWpGZ
         G2kg29y0xpQTDY3YLwmceB0736oypNkVxe6YFY8qF14fGKuF6SZvb7M3weL/iNFJY8N6
         gkY03oznUT0auwCaVyxbFXfT7nNNanF3Ko3Mgqjw7Y17uSUZCZ/QuznELbLyMCJnTiqc
         lxIIyt3j76HkKl7xwFY75YATTJozdZW72322LwGrnqfv2Ywv7zp0n3weNlSec0ng9cLf
         iY2YenwraHHoWF2+ssbdYVezbhQ0nlx5gBIsgsSO7m0O2ItiaH7fB498oKLeMdYGi3cJ
         DvxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325359; x=1797930159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KittVeBElIUAGmK1ARQlcEohnicHvgJ8EKvX/iuuJAo=;
        b=h708r6U7g77gZwxfuWCxn15Q9nm/Ww01ZOktclH7JuHlSPXgBdT9lZ2FNib+XZhBEY
         PMepbac5n5IgAThg5x1KkY1b6fF1MfB7IcCwqIx91orCPrTvVS55tkebYkvL3rfB1h3O
         yM8uYRsbIjvjkYO294tojK/o1qtmCxizL6/rMpqXqGKwsJQjs8mA+PnAjWMrtamlWMhd
         S6ZmFXmLUdieiXNziABDHpltXbohD/zFtt/U3jMClIR2rvYxvQBYHgqNa1QZtLpjIk0Y
         cME3PoGYmg02vvFpIPC5arriw82aVQ2pkL6+9Oa0+QNVpEEYfRKnIS8xo1UyqcJvvN7R
         ibRg==
X-Forwarded-Encrypted: i=1; AL+hErF1l+RjFS5/53+G1kZCsSNBeZXhsxK8awK6tIiq4Hax79E8a89kL0onaIp3L7HCmAUC2QsFBIbL6/ZR@vger.kernel.org
X-Gm-Message-State: APuU4Z8qjnKzBg1+xK+7YEHIDgvAj5RH431YNgstqeSEEuT1JBF0KkM7
	YnMrqI3oC449kipMFdL5XLjY1PV39xq5OAYy7JAM372JQfCq/SdI0m9i
X-Gm-Gg: AZFdTZcoiNV9rUDOqQj+Decm/XHcDHlMPg84g9gkvZRxWQHQwtmyX1sdB7mMoEs66nI
	EfTRe0DJgF/qbpidH0WPmA5DlR81Xlj308K0T5GT2t84LUonuykYEzMe8MOL4HRE30lwqEFcnUi
	02dUnXUyHALH9mqB8oJPUmv5bSWzHDzcrbQ74MgpUCsACaYPHqmtLSsaI09qkjeDqQH9xN9a8dF
	6tzrK3G7+YIf+YuI735LM4nSyLK794MaHyyYty4azafA6zmMJIRwiEDYvFbPwWzyJ9CKxUeGdAs
	B3ZrAVwonKma2ITGa6afQUL8qW9AHERva9r6OkjYyXkVU0JrOY94AyOitvGDY7/rKjL3AN5nfIW
	ZkFF9l2eO6TlMaYaccRo3tlUwuSEzAZwavelZn4FVfUu/Q8kj/NxYdYY9DLO2I4lLK+htTqld/k
	BAUsF0HFUigYPKD0bGaLGztSZXiBlCxM+FOvirKnScZG6Kxk5hZ73qy73CuufyqodPkssChwyxk
	1TQsVFLm8JBPu39f/CTcvPx/W5e1YsFXetc8J4QpkRRem7s+WuTQ9d9qmzsC05Q6NDpKFONUF+z
	jy3mJ96FeM25dzEZfMaq1R4wB/s=
X-Received: by 2002:a17:907:961e:b0:c29:3c97:c994 with SMTP id a640c23a62f3a-c55f3982dd0mr614830666b.35.1797325358112;
        Tue, 15 Dec 2026 01:02:38 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f89aasm34630166b.18.2026.12.15.01.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:02:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Tue, 15 Dec 2026 10:02:33 +0100
Message-ID: <20261215090233.3679843-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7E7mrhaTwvOh3x0Y-By5Qh8Ak7havM2xyi5-XCr88xA-A@mail.gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-2-wafgo01@gmail.com> <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com> <20261214-prophetic-debonair-ladybug-5f5282@quoll> <20261214125309.3215135-1-wafgo01@gmail.com> <CAHi4H7E7mrhaTwvOh3x0Y-By5Qh8Ak7havM2xyi5-XCr88xA-A@mail.gmail.com>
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

Hi William,

On Mon, Dec 14, 2026 at 05:21:16PM -0800, William Zhang wrote:
> The reason I suggested the enum is to avoid adding an extra entry for
> a variant from the same chip family. There can be many variants per
> chip family. I don't think it is a good idea to create and duplicate
> many properties for each chip variant.
>
> Understand it may result in invalid combinations, but  it will be
> obvious mistake.   To enforce the valid combination,  can we do
> something like this?   Or any other better idea?

Your oneOf works, but for the schema it is the same as two entries,
only the description is shared.

The file already has a pattern for a chip variant: the BCM4906 boards
use "brcm,bcm4906", "brcm,bcm4908". For the RT-AX56U this would be:

	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622",
		     "brcm,bcmbca";

      - description: BCM6755 based boards
        items:
          - enum:
              - asus,rt-ax56u
          - const: brcm,bcm6755
          - const: brcm,bcm47622
          - const: brcm,bcmbca

This shows that the BCM6755 is a BCM47622 family chip and does not
allow wrong pairs. It is still one entry per variant, but each one is
small.

Krzysztof, would this be ok for you? Then I will use it in v5.

Wadim
