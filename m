Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251550;
	b=idMNFZQYJIw9WZ0HemMRDmwE+elvhmdPXnX0f+uGZjuPeMqAQQnb9SqUFr+bKIVcWIa8
	 zc7liEg9LEKLRTCas8MyaSurtmlk1FEwkCB1OBf7eE7K09aDRvo8xehZE30SC+r1+i326
	 vPbf0FaK6Pu00VH9xrKb2NwKpP7KX4uzLz66aTNJGIPoSBUuQfMDgZCjq0wZMSOk/Q4uA
	 2qhOgs26+7gvFrivKmxZsD8teQnS3EkWIi9baxPxU/rWVyEyvMoj1t+6PaeJ7s+zikTQZ
	 x4+aq3V9X0ZOdHfSn/0vB3/7vlOuhTGwuvEnNeMVq87Q77xBKoWRf4tpNgo0IQBnSTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=z1HQMo2D8SaqUTIHlYwxmaeZTQP9v+EkAdQdurWrPTg=;
	b=l/OkmkOEq13DQSdeIBQmX+03+0F9xSMnOrCzshyMjJb3hahq+HNYfl67Ci+G9bbTcsTh
	 er33n+xL3k+qiXuUDzeAC/EHdBD7An7UtQSQlRjli8y+vQ6PiO4IK7SiEl3CKw5ex83mU
	 nat6Hf9zzivo/VhVMzcy2rdPOKNwi0ipmIDCADktmdamYfN93o/3pbBNutu0KpW7CLii+
	 1x9+vpKhRMDCKSlsdrYboUpxnMmQpjtpkeSlER8dGjQqVYH8MxLDfqEE8IG5sGFNlxUMh
	 /mBdIXdn2gPAjY+mRSf6KFDpUEjxFsOjKXJT+e80wwk5o32dSVR3+NcTA++UgUDVBOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/xvfMMr";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7A3606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7A3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/xvfMMr
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1c00498b978so2065483c88.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251549; x=1798856349; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z1HQMo2D8SaqUTIHlYwxmaeZTQP9v+EkAdQdurWrPTg=;
        b=s/xvfMMru4DjiQEtIU3BLdw/oCEw7lAziacIajmYQasRSGHkU2hP0yOe0Bed8H/2pz
         uBXnPuyosArV+uI8NwKqR9i2nslM7Go2luk94WlR0GLXUXFEuJ8bZfsfurL58M1R1NJL
         +RSR05gSOmqJcmkNLp1iTgypofmB835BVfv4qAeTIvLgH4z6VMYS0zAH4aAsqtBTtpV2
         XRBkNW7SHXIaXZtdtq+zZVltjF/xb65r6aO+uUMKzBQjun7kOGi+1+CKHKe8gfX9u/cj
         YMcem1pdNeZWO6QLqSyPYyaYEw3PASfXRuMa+C58wcug7kwGf+4f1/BI/OtFOFqz3hWv
         oh/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251549; x=1798856349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z1HQMo2D8SaqUTIHlYwxmaeZTQP9v+EkAdQdurWrPTg=;
        b=P0UfQItW0UgCEgxiUg7VMYs0ssQU4Eb0+jeGx9qFtCseoIam/GS4CWijyV4PdeUU8I
         uoKAaLmY1WSbLUwDNWSZm4ajPYlCwWMWRlXYvU9q4fn1XleKgGZGyA9EJ/xQvqVNgyFz
         Ku/1XzWxXW9fSVLE4hhR1TT9B5eq0itiLv0bVR3StUSVALl/hGQAkrKQ+yuuDMEMUYxc
         Utj40NLub+xfD+peNZgQvFWf8UOwfHt0lYLWG5T2XJNRQzg6h9Q47mrmqW3o9rKnv30S
         9TL3UoYHewga9nV3HjK1CB7t+BTIbvpoXh1aDwLK24tr8CLuVdlAgB13I8yOyTYDXxcP
         sNSw==
X-Forwarded-Encrypted: i=1; AL+hErFdI0UzbVq0pX7vv2SlP1rcw0tFP5ASlPE85NZJ1ANNJGGyZ/gWphBFWVbRZMdZeVyajK3EekaaXpZJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFzhi7jSidN7KKKBu8XxsIwbgmfZpzaJyX8LP8Au5Oz0C/q6SUb
	oqT00EMeAVtEMZNDInf0d2wtN3GFZtH/M/xbcorUzYwriocSyF+wf4Qd
X-Gm-Gg: AZFdTZfK6Oz9yYl7JDAYiklsbymAtj+LgK5LlAI27mekG2OudqW4Mg5WxqxPdRmLnaf
	5BnhxVFg/+HBqbqBbZK8AtXTrKcPDhyCEKktPYFTT2SBT8xGt/xSi58zgP7GHPoPxSRBNgjCxbf
	ZVWB18/NXG5Qt0pz6oThwQ65bSL0YAyGUJTlLuclDdnK7XvTeAMj4Xx1kh7q9buNHMdDIA8CcBN
	yb/BvDWNAhF+7LQ8TYfYknXqlWwcTaU3B9CwmDO8u2C8NeNfjRuJ3r35/+9rfZ39DbGkGvQNivo
	9Bq5w5Lbrl/n2D7GYbXOk3tT7FjqABxa90ZJ99BS+tu353r2kFs5dlVqciOTY2OIvLbu5O+wJqd
	95XY8gQqzO5pZ0a2WGt/3BRuG8PTiwc6I1phHEFrugp3598Jw8cm2NBR4pMe7WfZIFTgnxvnZJI
	wDiN7j7CA05XOORsBZaLRa4YUYo0WYLZ1z5WOU+7d2UlyMphWsrspCe+M9YC0cDialFvzxzz2NC
	pprDbc+GlD63R2XYdh1jCrCq3qn3xPPLW4vk/XzQXCEvHWY7c2KPg0szpI28jnRBqZ9/w3RKHkh
	uAtXW+ppLBqMavdTwdlFo79ivJBZsjWG+pemvRfCNYhwCSgzCTbbmXXEAkES287lOUuHP5lM6Z0
	lOjBX2EuXUnlp8En1
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id a92af1059eb24-1c9b9c97489mr12737246c88.5.1798251548765;
        Fri, 25 Dec 2026 18:19:08 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm60850689c88.12.2026.12.25.18.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:19:08 -0800 (PST)
Date: Fri, 25 Dec 2026 18:19:05 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Oleh Kuzhylnyi <kuzhylol@gmail.com>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/5] Input: hynitron-cst816x: set INPUT_PROP_DIRECT
Message-ID: <ay8kFSlXjxf0Dtnu@google.com>
References: <cover.1791233147.git.daniel@makrotopia.org>
 <ff91fc6f203d4442d555597cdb455b476af9da50.1791233147.git.daniel@makrotopia.org>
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
Content-Disposition: inline
In-Reply-To: <ff91fc6f203d4442d555597cdb455b476af9da50.1791233147.git.daniel@makrotopia.org>

On Mon, Oct 05, 2026 at 10:12:56PM +0100, Daniel Golle wrote:
> The sensor sits on the panel, so the coordinates it reports map
> straight onto the display. Without either direct or pointer set,
> event-codes.rst leaves userspace to deduce the device type from the
> emitted event types, where ABS_X, ABS_Y and BTN_TOUCH read as a
> touchpad and a touch becomes relative pointer motion.
> 
> Fixes: c87a819bec86 ("Input: add driver for Hynitron CST816x series")
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Applied, thank you.

-- 
Dmitry
