Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214230;
	b=QlJafjiNDvx2yaLk3nQU3mNWN4wEnFCHDuwiN5Pwtx8eeNphRHL59+xNifQoUAbX/BLI
	 mS1NiJRjuyd+BgPNbXvXTXLq/pOtV3oy28MvZiu0PNUgXquwaK23T3UmxnN3ScQnj+BUi
	 7K/Sr0l+g0W9Q6d+zRRoamhGKh0801mJB/i9TGn1HsMlGrlGpvD9EdoS13kv/EozFll4o
	 jqX/6a7b+o/YeVaOcBpW2Kr2sZeNCjFaU88CJf3t86TfeSEefxX5Vqco/98hrmeQT8l4w
	 iDXTNJeEvBC3Umjt0IVyJc/OexMswAsvynghFzBmIZ6gk4X/e+lEcqUTNrT7GJ6bM9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
	b=ouuoZzw3pq+Qo2ka8r54LT8QHjKbfLGwyusSJ9k0zGKyrQLEV/KsUQjqvEjy8MM1jCXV
	 oAQh6hM1ZGswgfpVcmbbTDLUbNG3DZfi/HmJL2qVZXM6uTgARzrkgAh/F9uVJcRxOwBY/
	 qvzSEJwtc0ShQc1qCFkiHcZQeziF4zvAVh7zkNuuPqHd8GF6EGvFIlMS6iUtcdCZpTyOt
	 ApnUjXZJUwkaE+KDwHVsaPg8O85SfAvNMrIyYToHCzfpsLVaw8dLvP96iJemha1NjstXD
	 ruSICwRJh3hefvrCn3CJLiaNjDCGLQXFhfwLDY1B0WiFdNMMySt/USX3Fh6WXYkgJ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwMHQ5Du;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0CF606A330
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0CF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwMHQ5Du
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-57ed36fe639so1430856b6e.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 18:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214229; x=1797819029; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
        b=jwMHQ5DuW6M+ykzmdoJvUiBLfc4zEecxl2bEYYeWPMqLE8gWjGNH/zAooFpejyKSWV
         5Cr66mr7oqs/NTZI4HzktTxV19hPMCytgyr3UlU+paW6TbbGexely8GjWMIKKLqwUcQZ
         WFwkLsOQpeOMYIbOQm8Do9uX+Kv/P6MxKt0GPBblMrffNP8Qk6BvUnwaaWXv8KPG6QtE
         2MORi/GMYVUGT7q1ufqntpMkOnTB2cz1rHhi4l3o2SZcnKZgrwbhH3lOb3eW/I55S+Rz
         TaC4poPOX2nbEiJlekOWtQ/zpuSbyAV8O9frp388PAhN/cS5m3qNQDB6JT8Vy/rntb4Z
         LBpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214229; x=1797819029;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
        b=Zi931D/WktvppxyVYnGOm6+cM8wnptvALe3rk2BxXsWOIBrU5yemU/IlHNwbV8m2FQ
         2B4b7vV8fd7dmiCeCfaD4ldJ7AJDhzeZxa6zw6ExFFu7ta+BuMfFAqnrY5KoxoWuEf30
         TNenH2ZLiAahDmrr2n8snpnXF4mDAarh5mPT2l0gZ0fEuBm8aYfBhFCuzIrhrYdqkol1
         ff9dYrnwBA3v8PAHwsDs+KLbW4UnLxb6bevCZhQIWzIH0sHSqbPgTyTX3ZltwXy49Ijx
         Rpmn+P3kkdcZ+YjebzjqV6nNbHbUhgrkYueD8ZLtW01eJ2TJwXnJxYdJ2yTuTLo3SGUe
         Avgg==
X-Forwarded-Encrypted: i=1; AL+hErG6KJzVKnJxLt4WswbIV+YwsrLGiTqMtkCdpi8eCdy0Mewtm/GRXWt2xekHRvV/PoEn/rzJCt5fPmdl@vger.kernel.org
X-Gm-Message-State: APuU4Z/2dLMG80WXpu6eiMkUD8urgrRYGvw+72IXxxzj6QxMT5wDWS4e
	MyD74S+2PAX4bBzVhIv1XwpQfovyh4ksDJ2T4jBTd4t7Qzbk5Xj2nAbt
X-Gm-Gg: AZFdTZeM2VaE3DHCdpxAO4++9wHxl1vUhN6+nAj3nBNJJ9/8xxCvVSq6zUKiIyKIJc4
	5TpsjM7QtYYT14M+TqQmq0qjjIYrFDRc3M+7rNliOEsYsmZzhFhF/jZJfFyYQmXutXceYSb9qL+
	xIHynFXVJ6CLz+gy4TvllsLXnNaufQYSIfv12Q8Wveoh0+kwayv2p6GVuwesoJ2TWxuO4STMqvf
	JYcgq+W5oMwR9Ic7fE5PeP+JH3icqSeGQRTrgm+mj4S9sn0MCFWeflj+CvZN6nvMjm3NO99nG3A
	cDQS9nugmBS4lo/GA1PD96gDwEMyddL9e9diP57Wws2nRO5zFVBXfvpnCHykAWEVl51FSK1I47E
	KwZyIuFROLEFbGnCV+oztxhODzkYvoUJWPoI9Y+L8KQtDS2fa097Qfox1E1FmH34JaM5+pVxCxS
	mx5VXaU8WowksWz0OnpGdnabg2Z+pysGYKgwoBDbGT46QAZ85tR+ITygEgdYKw0fcUla8OO1uVM
	Er4rEgE4/r4Rt1HYt2gNadIHCZlppmDWygYWgr/QTaMrK9QqwZOdrsKNe4Ab/mbVFVfM+0LI+Kw
	90W0Scwa5J4drNJm+k9wzni00jKoQ+LsrcPPwoeGLW57LdV22MGdEaagqw48O0Bt60mNhpSOVFJ
	GbnVwPZXAbfhBqEROB7p4PjA/u0SGPQ==
X-Received: by 2002:a05:6808:1b0a:b0:57f:b073:2402 with SMTP id 5614622812f47-57fe9b3ab40mr6795428b6e.39.1797214229356;
        Sun, 13 Dec 2026 18:10:29 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm5119185b6e.1.2026.12.13.18.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:28 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: michael.reeves077@gmail.com
Cc: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	Hector Martin <marcan@marcan.st>
Subject: Re: [PATCH v6 0/8] Add support for Apple Silicon DockChannel internal keyboards
Date: Sun, 13 Dec 2026 21:10:26 -0500
Message-ID: <20261214021026.2367622-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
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

Applied to for-next branch, thanks.

[1/8] dt-bindings: mailbox: apple: Add DockChannel mailbox
      commit: 94bee69ee6d4
[4/8] mailbox: apple: Add DockChannel FIFO controller
      commit: e50337da92a2

Best regards,
Jassi
