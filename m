Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251990;
	b=jxRfOhMXkSav5xnkzho6BHYNL5Oc445tbJVcJ53xoMJCDgxdymvVvT7+NQ6DErGP/eru
	 c6cShn3IzRMQEl+VbGqRcWBtAapWoUEn7hOPolqkK08GPdgus4sMNGRN7d4w/MVvSadqh
	 OVCQsqPmSVLOU6kPl6F2CTEEdSp5uoNFMG7lPuYy9pBYQFK0JlckimFAb09yQ/6tuv5sw
	 bi3Se5nRQMH2XQD4CG8gl/XzEugoBSDkpjL4fZxUAXCZD5hZ/webSkqy/8GZhuKOXxVZu
	 LDul4q0mzRdsb/+w0VJ6RZz0J7sqSZcqouvy5SiD64KhKBZnaCrwMrEnJFESoORs6eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=RLr/TXFRAg46xrx9beJ9szasYIIIQGV0/syS45Z6wZw=;
	b=hiyrX5Hxkg4kSWrqr/hmABOI5O7RaWIFO/R0+BCRsXTUDEEosG8jrvaJN3hxwvnEVaGK
	 LWCFI4clLZXHU9sR23EcP47ABJYnxprKzOQcJfMZ/Xz6+f/fSY7Tf2sV/+k14z4hmsc6W
	 2xPGdOxuRlHk6JrVaqX9UQ8VodIwCuy4rgtktb3DDwO2BsCIs37Uv4iUcFKhqVevpAAEN
	 VOyE69IYdoxTjwgVXyXey/iA3ERQ4jBoWm3mhB8dEXUDnDFA3w6S1CwM/Wli2idIEn7G2
	 Dx3+kaugjrgdxsnn2HOSq3+G5xRjpzxd0vVJLL7v1V6bAi8hkVebI4bztnlqsAglUww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw+7eTU0;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DEFF7606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEFF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw+7eTU0
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so1715364eec.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251989; x=1798856789; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLr/TXFRAg46xrx9beJ9szasYIIIQGV0/syS45Z6wZw=;
        b=bw+7eTU0X3IotRWrItyZu3lORKDuyBoAbQjve7opkXjBVDnGiz28FOPMSjSgnV9TKu
         ytgoK0FGP33aRYwdijcZwGVZrBnp16MqBuHIWdCzRzJ/LooHallR3U6QH8uE/7C2Zv6B
         2apCF8CvrxpvXjatoE2qycZpLf1L5x3g2eUg352YeVMMYcak85AWq1KNOQuqPOy77uyn
         v6Kb5i5CU/5kM9SoQAAQoEhNogE4Hx1Ym7QVstuI0SlEr1PD1fss25fJkMtTRbSlNrIf
         M9EhqD+/um5YArA/1QLMahA4YfVbgdye0sZgQonCTIFfIgQ/tnAVI0ZlHw2+uRbplc8P
         8PWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251989; x=1798856789;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RLr/TXFRAg46xrx9beJ9szasYIIIQGV0/syS45Z6wZw=;
        b=Qm3pP3FdtDjd27/KXM9NGbB2zRvKHjhAhelrMcu3Tb076sB7UBedcnEhEjTYmgvSXO
         MJiWZw4FoNp7zxkygUGUNSBu5TSwTxFhDSBWMYoKtaiveTrT+MZkCZPg7EtRmpKxwfvA
         I+gEYfsm/IRi5zx/ha1kyS8Hwi4Y99XuhJVVKzd7E8Ejfi6286rtKCppg3Us5Tm6oI80
         oWCV0sWm61VeJgcWt8ydyloCCsY9NL9BYPuWhP/21lOlTratts+5/fcbhAKD239PMi4E
         dzYLCXILWLtbsTYRNyIfYek+02EUuD5NEfR+r9KzB9ZhI4d/u9d4+QCVaAYBID7EyaGb
         PUYQ==
X-Forwarded-Encrypted: i=1; AL+hErG9xiMWMTD6QYrZJfJA7TKlUA0j5oW7rsgh5wjdjhQGsQnXdxk+I297DiaYKdyFHobWX8IQIKGaMF4T@vger.kernel.org
X-Gm-Message-State: AB4q+uFGw6nz4m+mtswGkWwgGm3dg5GokIumwZ36+UXORPI0VmvvZ7pU
	aMznDm6WODyy0sXRqvrxr0qTxeLOixnjV1opIe5E55WxNBjdi9OwlqeE
X-Gm-Gg: AZFdTZcbfk0nOHEUrgRDJsLmuiTOJvLc2ENghThDPC6GZnRo+EFy3ICUzflxGzSuGSq
	qQmLjY+HxGQOmx2eX/bj/J2/yQOQy0TFPSdgZuTvnw3kDJymEqjEAF9FShJoCb9+lg1cAV8wpIo
	2B2OvJnKQ5mKAXvlHuvF6HoJGWWVjLAUzSbh/aCSXx71cWI1kSA4MI/fNCHabNopiHj24qBXPep
	Q5NT5SWb+9eq0hhjN4bx0/A1oBkKykeem83PSlTwQj9w3Tqt9V47pTFrisO8e26vtN0r1S5CZ6a
	5uFotUrNAMw9ApFhGtUAVkNTAaB7yJYfSTECcBYSsv4Ykl1GfWSMUvlWJhywvcLjoEVgvSU4g96
	0s+92538EyBfT6klqGIYSle/zpizRkZdE5zLtLLzdGjIfCtR8HsZ0JJIKZkDuEgBI1bT9soTSDy
	YpsizdwDy+Dmqnrd7pCBe/AGsa2cKCjhJF47IuJ+tOIjLV/8S1qnJ4h5Rm11cseYODka6+SdE7v
	hskPjEdNyh6BVLqaw/Gqiy2GJ1WE8U7/icMund4dWdJ4PwHXiIZPtlCqzzwW+x7maxOK8/UyKEx
	QZUzxujPHqrRxjLXal2AfwFJkP/AekxTlohyxxNcm1kesW6yguGuI/za+xBFgl8csBxG+R5UXwi
	/Dj7FsbkgAtydczPxqV0ih3DLTF5FKbOl7vc=
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr20497752eec.27.1798251989025;
        Fri, 25 Dec 2026 18:26:29 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm19817085eec.2.2026.12.25.18.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:26:28 -0800 (PST)
Date: Fri, 25 Dec 2026 18:26:27 -0800
Message-ID: <2a493ecb28f462f4d8e7e9bb2e0ca192@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe Kleine-König <u.kleine-koenig@baylibre.com>,
	Oleh Kuzhylnyi <kuzhylol@gmail.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/5] dt-bindings: input: touchscreen: hynitron,cst816x: axes and panel
In-Reply-To: <614a8ac3f9e568d6ccf4787f48b894ba8ce4b584.1791233147.git.daniel@makrotopia.org>
References: <cover.1791233147.git.daniel@makrotopia.org> <614a8ac3f9e568d6ccf4787f48b894ba8ce4b584.1791233147.git.daniel@makrotopia.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Daniel,

On Mon, Oct 05, 2026 at 10:11:10PM +0100, Daniel Golle wrote:
> The chip hands out coordinates in its own frame and knows nothing of
> the panel it is glued to, so how it is oriented against that panel,
> which coordinate range the assembly reports and how noisy it is are
> properties of the board. Reference touchscreen.yaml and let its
> properties through, among them the 'panel' phandle naming the panel a
> controller is mounted on, which asks for the two to be power sequenced
> together.
>
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

This has been superseded by commit 79f177c3de04 ("dt-bindings: input:
touchscreen: hynitron,cst816x: Reference touchscreen.yaml"), which
already references touchscreen.yaml and switches to
unevaluatedProperties.

Thanks.

-- 
Dmitry
