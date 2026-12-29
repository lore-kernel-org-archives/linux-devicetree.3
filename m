Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798539435;
	b=QDMoehM0uXpnWFZS/2/INWomFuU79hN+Dm3v801Al1RssGcmI5FKdRXucWytVoCboeUC
	 noGEGRdes3rJ44/10AHFyR8FRdLJKJ5iBGjr5dqtanRwIeDbDPr6Kz9Z33Jo8y9JZ0S75
	 +oFJBOi9Icfpmx5FTcsdr6g0t8u3+Ic9ltAswOM12x62vH65AUnemVT4225sD733kwkJp
	 eTwn/iRMYoHF0jbULWbeysECyA9uVZ90vTIU/UsHi7PauEkDREVl+kPUgIA+m9J4GNNOD
	 Dh7hiJ2Bu9+tdIUCl+HTltFCnzxUQu7IBjtjyFgeK5HVCdO/pA5nmqY40VwfWnnHT3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
	b=PJ+Rm/zQITaC+LizTS7/OxXrnd/856wzQk6IqC2XEZG88hvoTbRg/gdYjAWQXJbXAsD9
	 ZjwuO5qNDTigkSmnnTmbbw9miZHtj4nIZg0GUH/w/AL1/jM33oQOEH/oYqwJwLx1xRyC5
	 Iw82BYFX67H/bSId2oC7CzceGEMIu+1oM2fv9ZbDMhSuvZVh3HzBGBTMK46/tnZoxPno7
	 1w3a574ky8RhsVhQJxj/lrMVEsFUfCvjx0QaXoucd4rWnxj5tq2sYucRd+vrluqpqO/7t
	 jHfYf8+ojKMq/zbq+f96vyel4PKRavR+w3ikbJCaZt9GFW3jn+kEt8G0wD2vvo3UUEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hf1HVvIT;
	arc=fail smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCAE606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCAE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hf1HVvIT
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso11520641eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 02:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798539434; cv=none;
        d=google.com; s=arc-20260327;
        b=HSOimkN0T/qAIpv/xm4tGZuEaTVM0Hky6tRMcn/OxQttVJ+OpBKV54XYgqMXTjIIoy
         podaU1alxjOjIBxqpGVU17xO6Ky6quSWutmLf3/lgieRcPu6dQcaQZb7KkvaDDw/79F8
         dMTB2mOC9zWD4BDh/M023xcEmUhWn0BFgRgl5rN7XLCQWH8hl3YdtMgJ1R0rCtsGnb6g
         tDABkKQQN+Zb9wJ5vxX83njvOArOuz39w/3Avthp8gV8D9u8RZyWlOGpTodrqZ0F9Bxp
         f7588xllCGMOnzlq/TeTxu8okx6MBdZQISQBCnDiBvtmmEusq64yl++YmCOwZThTar4P
         d3kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
        fh=zjgclvAfG7xmYNNuL3Ld9d5P+O7c3KC942xfcqK6hFg=;
        b=qjH4oYs0KSiZd2+XQXOZvWAkOT55QTwv+HhEA9yNvbpcfBeYymFZlMvcUaGvkc2T35
         TUcBANJ6bahQJ4Dcq43BVJ8J1maTHZpvJAdUw47H71cBUo1CQSx6dU7ghRWPI0RZZTY+
         dRsjNj6kNaZJ6vy2bIU+V7j9gk/s0zZuUeFZrP20Cu9JPd5SqxiyGhqYiT6tPVzAUaBq
         Ea2870Wr8iHsJmayrwKjwyRoDdZJ00eVt6mHtpmBUrN7rmFw2riNT4gPSUb/zGnnA7tD
         uM6QbZrpUd3gK2c7Ec0s5nCi+xA1uNfrfOyaQVvB+7r9LURHFltUBmUqBM4PR6QtVmHo
         YReA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798539434; x=1799144234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
        b=Hf1HVvIToSyE0Sg2VwwmxQ2AOlWQ161kWKV5eowh9Ohz1MRw/XLnBHl1kkm6r3+vi+
         WWfHTt0s45OqOqpruBNwYQ1nOcvcnMgeIMbg/k5FZG9fKWbkl8LRU/XCRPqMWNFuDb/F
         NfV43z5/bQxNLmHfXXnYx6GQSBDQDwM6a9aTqAugv8pKEdSNwH7/REDOkDkGN1jzkAjI
         5XbCA60MZVrwMzwhNbzo8AseshTAQbw/qis7vatqLid0j3gOOKEO0u6qw8eGIu1B07yW
         uSV5PRfxjTTZa0GRjr81qWZMX+06nIqimxOHydhewmSpkj0tvObf+2yeuFAczs64Jxx5
         DJZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539434; x=1799144234;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
        b=tekJcGaQh62At+k9gFglh4qVwjw9Bg4WNVE2p9hGllOYgPkRCwEkbWjxKa8o2dL4Vt
         nkWVqeC4DwVnhjr3FJgpnlKXEzalJ2TwUaK5BDT9bqf+jqYgGUt188UJmTBlSx3Yo4o9
         SSYufEO9COHb+Nn1EGi/Tdls9Z0H0g22C7orp41g3Yxt2JEGmJlkmpubExNJbNCKDT6n
         +P3HqBKxOIWA12N0tFlRVBJQQqRcVk80vsN//KG0odyPmYPt2FcKXqmQihcU5a6gYUos
         UkPndqc9lF6K+B39WyImKGLa05OGyw0ax/zaYUtmtxC2nyox83b5jU5kFxwXW9KJ7czR
         BLXA==
X-Forwarded-Encrypted: i=1; AL+hErEyZyrSd8leoquVk1X+aTm2CW6i/LHkZjnIehQWJz+P/jsL6FrSjZVVoAcX5QLkykg+9OJegdlwD2+w@vger.kernel.org
X-Gm-Message-State: AB4q+uGeBc1W7XqLpwXP0AZy5Klmgi0zbUUXFcg0/cVfBWa3GV14ZItP
	bbP1C+W1HxZ+QwlV94Iz8O2cnBLBLsoYe2N8dcvTi9vEj6yYyzzhIgOyuLy+4rkn6qXPZtIVPG6
	nHbfs0aswFiSMfUbN4trSgtZFYglb6HQ=
X-Gm-Gg: AZFdTZdmLoJiJZKTpdW2lpYQ/7xbEXrNxXcozbh64IMAepiCH9JRt/NUMIlbkdDIiDi
	Q3LCYPH25nxIRbo7KHfCZkrbPZGgLcGPgqLnAhiwWu5FGoTyjBD63lV7DCt+CRQIG6tbEs4daFO
	QbjuyCUBMzqU9AZxduvrl/BsNmGZsUxmW7Lblp+jVk9d7JmxrDgG9uCyKH32Ihq22t1A7m+MLCB
	Ir+w3r/C+cmhJW/W5FZfNZoqQAXxRCn9T5RH9y8cSKhScKCI4wF+d9X9UxTUKwsGFGUjC7rckNo
	85ey6RunSZVz7KP4zAvk7VAVzFG0ld43h0/nAQ+wqlpcM2e/07BVrXs3gTzODl092sbU3f+Ich/
	kGWgXxI2nwWS2ljzmfZa9c5x5pnw36BMCrf1IW1nnRAoqd2jLjJzsbYaKQzH7vVIbHnfZBSGbwH
	k9HJP8Lhjh1z6ef+Y71Q==
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id
 5a478bee46e88-38b278338b7mr31866983eec.19.1798539434342; Tue, 29 Dec 2026
 02:17:14 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 02:17:13 -0800
In-Reply-To: <20261229-glorious-groundhog-of-triumph-21a248@quoll>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com> <20261229-glorious-groundhog-of-triumph-21a248@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yf l <lyf98405@gmail.com>
Date: Tue, 29 Dec 2026 02:17:13 -0800
X-Gm-Features: Aa3M54qpqScJxg6jupGDTxnkOP3J9gmKxJ1u_xFFQFeoKibOmm7YKcB-xbpPxOM
Message-ID: <CAGB8mR_+gGNV=iiecHkUVTOJgoSK9p6rgeB3pp4xNSLgrEooJw@mail.gmail.com>
Subject: Re: [PATCH 0/2] i2c: Add HiSilicon Hi3516CV610 I2C controller support
To: Krzysztof Kozlowski <krzk@kernel.org>, Liu Yufei <lyf98405@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 09:45:43AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 05:01:02PM +0800, Liu Yufei wrote:
> > Public TRM: https://gitcode.com/HiSpark/Hi3516CV610
>
> Where exactly? I went to above URL but see no TRM.

The TRM (SoC User Guide) is in that repository under:
https://gitcode.com/HiSpark/Hi3516CV610/tree/main/docs/zh-CN/overall-archit=
ecture

Specifically, the I2C controller is documented in "01-12 =E5=A4=96=E5=9B=B4=
=E8=AE=BE=E5=A4=87.md"
under "Hi3516CV610 =E8=B6=85=E9=AB=98=E6=B8=85=E6=99=BA=E6=85=A7=E8=A7=86=
=E8=A7=89 SoC =E7=94=A8=E6=88=B7=E6=8C=87=E5=8D=97/".

Note that it is only available in Chinese at the moment. I will update
the link in v2.
