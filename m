Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488778;
	b=gZDNUoY7HLhKigUrcRy1azgpR0riL2+UQJxUBRvmokyProTnlCshxYbocnZ0tVzdAuvp
	 dEUlBqDiREtSxItt1gsd/MunE+e3yR6gXeG/Jh/FA5FjClsE8L+Q/riRiwbhQvHAzz2uD
	 vW4OPDrb8q2tQQ6D18TuSK2nty2facCUn4o5uFKY/cTjbv9WBXI2+mdJ+UhRyavy5/sPm
	 /vfcL+mbYiYQiOtVQqF4+ODACjtYlTmPzPWDw0MNFs0FG3cadT2kc3m/rR52MA31862ti
	 iXzbG/pmElj3Az+iLhHoRFYLZkqur9uWoXQsQXa4nj/BYda/+lVwC/At96fR+gKA4YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PS3j7Co6nfQmGAwscNSf+pieTsmpKrpPEQ9a/6VPzYU=;
	b=nf1s5dMIkO7Pqy3Ud+YrPBceGQJ68C4brlCkAeH8ad15ihcLNEM+jCmu7dj4QSKYArPJ
	 eKSbcRkFrCcX9gaKqP94juOslHWNZoMco5gyPZbWkpXZfiSAvtLxTI8bSKL9RS/piEa1Q
	 pozVbR/IzVIxqzeY7Mno4c/PLAIMQ3ev8Pyd8/RMCAFu3bzhILpjFfKtQbjAwvHSbiENN
	 sK9QZmq785VkrIWkVUWXXcsgaRuez3XYZmbnIX/YuIzmvzxTSsc5YN3oz/xtcwCBKDqJH
	 zK+mdi7jyrNYvzZLWFyMWx6aknGrQMp7w5x+Um5CeuSQwn4acUFLgtUC0XRAsaDSlQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PeMPIaXV;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32997606A321
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32997606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PeMPIaXV
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so44001a91.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 22:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797488777; x=1798093577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PS3j7Co6nfQmGAwscNSf+pieTsmpKrpPEQ9a/6VPzYU=;
        b=PeMPIaXVmmeIshxq7CR8MHyjPS3/G+r0HOn81kKvxNPXrXWZZrTDiTEaKsnuKeQhgs
         EVFu0xW8Vc18IzEo9eiFzofk5s2hTHyzy7UM6Ib7NePxfdvHHbeqpEJo2DNnhw3jWafi
         nrlIKXmrN4tGBsPZK/ttla+nJnBBWKLmIoCeZjfsSkvdy5hAuA4aNfV5By9EztuxP+jc
         vgRi2vYFpvYRuHtj2C1TmznvMOaVoc7SJ1WGfreYw8A9D4I4nRpyDVrt79T9gJzn3Z/+
         55xPi1eiw/SFIFmiDCU941953TOwjT8vRn5dI70LxCi5hJcOs+28KVuVu3um9+kUwvJQ
         g/8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488777; x=1798093577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PS3j7Co6nfQmGAwscNSf+pieTsmpKrpPEQ9a/6VPzYU=;
        b=O/YzeKioKbvigyuxXDR0CwEUDO9jpgPOuHDrkZT+NuKekUjBz6jD3vyLVtORIEZmxe
         DD3s7jdwENHJAPA8B9TgIhwJkeIZMCKh++nD+ePdYPlkVzxoOhCBWqkLYjJjOXKjaLSk
         IPhepOuEa/j1p2qexRt1h9mAkG1spZNtQJuxfXAj1gqWlzsGVy7pz3lPzgfa2nok4DUF
         FUk1ygr8IPDDrGvkipUxQj+n0t1OXLI3v9GFxK8aWuY/J0xLx2v5AO/U2bivmWt3zMjE
         EMgDStjiPWDIqlz7rrU+aFBv+6gUD98UjbVv1BcmmG3ApgjX76ks10fxFetr9kx9taCt
         Oflg==
X-Forwarded-Encrypted: i=1; AL+hErEE9wswvk1wREZjmLw0EUOH1Rsx2adqVLqCDdonBJ5FnA97mQX7Za1JKjlTuB9YoRfCiDGfC793eWmf@vger.kernel.org
X-Gm-Message-State: AB4q+uHiaYO6Gj9ZyiAFO+H6CRPPieGoGKH6odS26v1VnG6Jgg12BUK4
	QGpm18mrMpe6HrmlM2dkLoq5cHa1JRe1G+X/llOTe05c1QV/LKkJyb0E
X-Gm-Gg: AZFdTZc9sKPT/16B1V7l4Ns9p6f/tdBBwlq2ob2X/8Pom+M8qCSUyoQST+L/64kyUAG
	+w2BmiBRq4Z2SsNHEnuZuCO0ezqdSxjNrHaz4t1y6cXAtEyrY7Px/2fp6gWhU3qrlGUCB5IabUR
	Ft4pGGeNBB5OJJntwEvB79QK7SXCONBuCbGRkmk5QgVYJeG+9B4PammYUgylxgZlui9nLLfH9I0
	v9RpIf8spuab80JwljYYsXVSq0oHubOU1+kPvpIqeZKY2WQIR68SYi//zq7JURMg6O2vrhrP0r0
	ShcY0LNcT1yFHegBA1LxT3t2XbEATVt3bwkN5mr7XTDjrfGTE/GplrUkNsTF/mNPknpeaQcYver
	0Diw2ZAJQ/hAP5AjPH6J5SIz5IzxTEluFd4iMDnEJzvTTQSY+KyPxH0FOhtdyy4w206+W7vWyZi
	BtlKfgAbx6B9HPieIfthRuKOlzvQmMie7nwXVCEFWuTTxf29/v+qnz30fgLtMpS7uQhOoGNz4r4
	a6IRURpM29hMlzj5U738VisxwcTikgyOJIRNr7fKUjw4All+Z2HEgD2hyj5CB4A/jzVRLijEy8g
	oD76v47XiS7aU15FcYYLR97Kqlsy5Gz2x6Ll48egKEa1nF6Y0zaL3w==
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr1096148a91.0.1797488777174;
        Wed, 16 Dec 2026 22:26:17 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94580ca11sm5400686a91.0.2026.12.16.22.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:26:16 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: devnull+armandas.kvietkus.proton.me@kernel.org
Cc: armandas.kvietkus@proton.me,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dmitry.torokhov@gmail.com,
	griffin.kroah@fairphone.com,
	krzk+dt@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	u.kleine-koenig@baylibre.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>
Subject: Re: [PATCH v3 2/2] Input: aw8697 - Add Awinic AW8697 haptics driver
Date: Thu, 17 Dec 2026 14:26:02 +0800
Message-ID: <20261217062602.138576-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261013-mainlining-v3-2-fca981f62b57@proton.me>
References: <20261013-mainlining-v3-2-fca981f62b57@proton.me>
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

Hi Armandas,

On Tue, 13 Oct 2026 16:42:46 +0200, Armandas wrote:
>Add a driver for the Awinic AW8697 LRA haptic driver IC. It supports
>FF_RUMBLE and calibrates the LRA resonance at probe.
>
>Based on the aw86927 driver.
>
>Tested on a Xiaomi POCO F3.
>
>Signed-off-by: Armandas Kvietkus <armandas.kvietkus@proton.me>

Thank you for this driver. I have tested on my OnePlus 8T and it just
works!

Tested-by: Jianfeng Liu <liujianfeng1994@gmail.com>

Best regards,
Jianfeng
