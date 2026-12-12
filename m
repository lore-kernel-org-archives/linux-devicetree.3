Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079757;
	b=arrEGIdT8NFhZ2of/MSBXCZMzqFO2/V7Wl0roolDmTYEKwrzlsWvti6GmGKjeN38IHjk
	 Jp/MAbhLV/x5qeXXFWmzHKbHtB8XYJVKIn0v7NZNdsUC4u7q2O5mRghSPc3+PMpudMvaW
	 wltJILjoVrfINNZwHsOdEP7CJM5/PhXYltbGXiayBF1bfm3kPyl5AJso72MYZC2xqc5mx
	 IGFCLmCgX1OA+B34CnSC/MCh/D7sGaQmp00KzxvPdsoJDRgzhDvE6x9orxA14I0JtHgME
	 ayrarEDmkatrkKC756vYQZgLt0sz49cExIVB264LxvZHv4h2VoDzTvzhpukmhmVQYiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PiMmu/iWJeGbJV1p+i+iViMLeBZfMfM/E2/0mawbOlE=;
	b=b9ON7fIwmKlN8Iutc0UBmYDosaJX0KHAxa3Qu+cN/MJmGruFEiSF9KL4CHZb2kcTw7AX
	 6igqDVVp3h6I6zbmyOAVRQ1pyONCNpPOaF2uOYMTD5hbqhONidm/zl+zdItCU1VSaWXiH
	 cnufs5LaFabfmRD7qyp/EObz8GaTBwxyHWgxiA8PDAkSt+I6pTHCEd1n98pqpj+YJPOP+
	 MECnI6nltuvgyHahCiTPpq/e7Cw7vH6Rq8Lxn3QyqdhvuWJ+tGTK3XzbEW6iTjyc/6dIS
	 T/nu707rgG/V/WxXHBR/lHZlv9QAW83jBdMjSGqJ3Wqb65IxQWQmbUA9kbe1hWh/EnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIaFiZZ9;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CDA606A33A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31CDA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIaFiZZ9
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55d67e5a29so251819166b.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079756; x=1797684556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PiMmu/iWJeGbJV1p+i+iViMLeBZfMfM/E2/0mawbOlE=;
        b=yIaFiZZ9OXOK5e9UmxcVWsbVR4daR3ufYML8gwkmYgAiuMu1SR22mJNjF+S0v2FR+O
         sNzH0SV3zuvzILb2FyYFyz4sR9t20/Mj2MqlZQMtUbODC7dg6aWGsJn74lfLvbZlLpKL
         zZAv7YGL+IfCGstjPfASHuWHKIkXaEIi6uPtc7BIxi1ijheszXA+GP90uE4G2kU4Whv4
         5xqzboFBxrsRyzRdRZdKUg3bI9Y2yDi18STlwQcmGOf2F64ybSrCYhrAMFaeMhg+SvLj
         FB+LmL2W3UmYFd0MlRxqxttBN3Cdh7V+w+CpZSmvU57miNF8YndTqB6TJuj8Ibs25d/3
         UydA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079756; x=1797684556;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PiMmu/iWJeGbJV1p+i+iViMLeBZfMfM/E2/0mawbOlE=;
        b=SVe7PqecbBcV3uQJH2+hCSpL39jcizQss3PQxJsJPQZm0ECjTRiX60Y+02nI3FQSXC
         RG6b6TjSnNDos5YrxyshKK/pqPBmB9ceFLxDeA+8bGp5GUuvKB5O1Y21Bfxe1UtYcKXX
         PB2av/tCSUQ5+VEKbRC1xIY6YqZ7Mg4RxK4FGDBKQSHGZVmHNRFSlNNy3ChrxG+vkxIG
         CAo6yFnzlAem4koIOsR24gliCWqQUnM075cStFGcnNVrk04qmuLLYfAYw8qDJ8zayO6T
         E/g/lgiiePfNT7ASU+ty2Hspj6sQquT44LA1+9BQtPWjnakGmds4XZ5ScU7IB5rUKm5B
         bp6g==
X-Forwarded-Encrypted: i=1; AL+hErF6JE+whY2vDwMPlEtWebsid+bIEAOy7KUwNemz5/ZxYLdj/4KEItPwEYo9srWn6RvYMW/OjLLbOdww@vger.kernel.org
X-Gm-Message-State: AB4q+uFKC1nW9rOjte0EEwC454/+8BuTOctogSktkIXDnjr0NVQPAgRS
	salhYvYyiRCkyGcVQrBRKIAw+4A1nX0tNXHw73YiDY+7iwN3AmiiqABL
X-Gm-Gg: AZFdTZfrtskWym/Mq4l8t28krF2ziAt5kyZ5tpbTiHsCcai6Z7oXklWZlTc3JSJ3QKq
	kD3h+6VRA57PQqUkB3fpdBYgcbOZT/sCwYeQ3RTWpgQ0XrIvqDoENf0QtH4dpDE7j8ouJvYDIwI
	T/CZArtsV8sWJUQ0iidmk7kzlOUCTICY1m6PfrgS0BIawU5oTf4Ts7GPShCvx8nbeZLrq1RWzY5
	LiWCIFrmj5xyNQzNlmCR+jGOTHz3ZN1W/ALpIPm99KQ2NAvpjMLO4u0Hd1gd8JiXtxB1X7xSTt8
	0UyZAOPtlc+xURQe1EdpHAyBsq8yQrzfKayv5pNPcoEopgqkLshunFftiCV8qGzjzTd4O54WlA1
	hBepwAbXx4tvX1VlGX42Pq6XPiHi3Xi7K2LUNdt4g/7Yffelsfn1H/itaxOc+pCULWumJfXZLyH
	G8wSlYgZuC+9dqhF6PHWwcXoJkNWiqfF07e0JqCC+ZgQNCMgCGpji63nEYN2OaU/MVUdQQFAb+d
	DDvk6JgaAB9WA3DBbMxEaa8KaFjOrquBzM+uAcnA0b8tAlOrCZLmlVFu8/Y7Jxyl/CtR0lpw4NF
	ypgaPd4qWxlhvZZE69AWMAPx0w==
X-Received: by 2002:a17:907:c26:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c55edd7e120mr75504166b.39.1797079755480;
        Sat, 12 Dec 2026 04:49:15 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9a2sm194804466b.20.2026.12.12.04.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:15 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Linus Walleij <linusw@kernel.org>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v3 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:49:12 +0100
Message-ID: <20261212124913.1492570-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-258327@kernel.org>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-5-wafgo01@gmail.com> <sashiko-outbox-258327@kernel.org>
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

> Does disabling /psci leave this board without any restart handler?

Without more patches, yes. Linus' patch "watchdog: bcm7038: Add a
restart callback" adds .restart to bcm7038_wdt and is applied in the
watchdog tree:

https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/

I wrote this in the cover letter and tested reboot with it.

Wadim
