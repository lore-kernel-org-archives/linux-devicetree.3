Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251512;
	b=TckC6BGsuznyq8P81Nt+CRZwkaWftR/sQ3yts5JAMtI4NMHtgiI8xrwR+F3Y1i5mIee9
	 pfnx6AaURbEROBsJszHdshzpTRCjJdGAQOj4q+YnBfRZ+5jEaE3bQdtTrCIzDmPb7oiy7
	 yyXU/5RGLJMIHy8n1o6z7wuLN/Djve1l1cej2owf21HMpQdwuPM21EoRuCGi/9dVsVBWw
	 xUxM8v48m+v98FDl7AMgwMSGSg7jREe2CezKao1+Z+qxnLkk8yH9zu9KQPMPQqSeJ2al6
	 S12ruaaGkCyeIDNUC6I2t8C7h4vQ4Yaufo4fb1TR9O9vViCq7jPD8gVScRHXxOIOPtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
	b=K8KKxqE+9yesY+t4PyKpZaizpZFPSJ7SL/Kyrk4g+3SOSIRja7FF9SLGKuztHtY8/YkU
	 JlOUMRdukfx8+5c12iAxR+DoWkLguRDyl2VStNVuj+qPW/6F1w7nFPtJWviSj5sI80Y7r
	 cyUiZvv7vfnWooLUMNBsvWiAe+O7VHO4Qh+Puukmi3T6rNQhMDNlCLebMnotU2q6jSTYd
	 ZpipNTFoGV+gCjzDMtpqsVnyp58LJCt/o6slwndhiRNPgeDH4NcQNYI01vcWg5Hev7wtK
	 JHq0zt9n6xiZHOO25/Ld48e9awCN8nFSWc42o3YHdMQZXu5K6+jocklt4Y6OrUsNZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyMxMVoP;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA0A606A329
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA0A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyMxMVoP
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso4168030c88.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251511; x=1798856311; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=WyMxMVoPwPEBMsU6p6zp89tVYkOOu7mRO8SPh8EhFWN39//Qx1jCgpVgS9VOuJVT9/
         vtzhXH5wTto/7g4ArIml3zhtk3DfhnmiviyB1tGcdUnf+VsBjrkQCgh9WuUQPAWP2LYg
         7d5DsksSX+6O/DbQebZKot2QCzAilWbnWbzd2+9XHoLsI+mSesBw+VduEwjYYGiWhY/h
         pjYPhjXjZ7mt4/bHhI0+boLI0EFLT44327IIlzGQV8Lp+w6XJZjE+gAwOhSS7X3qGIDU
         KRSon0+4OTXJFs8aN/HivuQm1DEptuLN4bqSTwJdbrLJfFuz8f5368yAI655aC2C+gZM
         5qpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251511; x=1798856311;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=BWRDZ7/gdUi5+rD1c+ijzo7bp/2ibptrhzL9O/7LNbixBwwdXzYWgKxXTzUISaVvek
         t4oDQzs/Dau721xRLmpjd224uvji1x/55+Bjod04FIqNe6efdrmouX22LxewLYtXZq3f
         kAlyugTpcq8GWW0H/aYeiY8PRE+dGaDljMXx9A7FX5agfyIrrGpY40A1RG1yb1AL2CNg
         Y71CuMkDDvVt3EoFsSo7RxSpvvdtLnjdco8VB1h31JBvDGOs0X7sSL1nxihna+3lno0E
         QPB5Js9z5xPrOs2K/6DHdIt8kArcyP/AYWfmzB/0YoToEaVzeGzBvFC2O9R9KkP7F65m
         424w==
X-Forwarded-Encrypted: i=1; AL+hErHFtpxho2rtRTyfgpBra6NkqFty0FfWLs+S/MrkUjqd3GeIk919lG3t5QFMHaxxgVA2GAdOGd7J93Az@vger.kernel.org
X-Gm-Message-State: AB4q+uFN5YqD45zd3fB6G7XQ6o9+N6DobIYqnj74ARu5nF1Cgb4ItG+b
	fiv1ahtGXTB2mujeKRGyd92MAU2Kg/cwKBWEp4bYUyL9b2LQwZy5MNr4
X-Gm-Gg: AZFdTZf2r9dtERuk3px9bg4QJx7iBoxjOklsrDVmYHpqpsRnJJR+BQsdbkkZJp+DU0e
	yoOsEpKtYrg+n22U8vb/WJgRXi+GadGXAmyuUustQmmE8VdEE5kDac2Erfw9gLDDwhRrQwy30s5
	CouDH+ScBz435rdPvTh8CoQg8+wTJJtcflmYQUjPAzV4yUBn/Fw7QAtgIP+o3NJWopa9CEI9a8C
	uu3mnJ1Z60zB3H12xCvNpef11Qe7SBhMpvdRBnEU+sFUKsOS09yGtuhKwB0nBxyznDWdzSpwnwG
	B6rX6dHZTB9Bomoq/LdUTxPzxLpBbAnAEVFE/XhrwKWH5nyXfyJ2dm7PikqXsGwk+F3wxAWyhXd
	mNIw2Tsj4s86P7qjYdHc+NgSky2zWmPHSUnPFFMXFBrXYBRY1T6KElTYFh6uAUQa9trk6/imObH
	CypCQoA9jSXHg8rthFhGDmq10paqu83px8qoSfIDsh+IilUAVNqO/ULmQEaD8nY+ZJQSI3H3JE+
	tJ6XavDYfnsH3Qfm84lmxUbw2gLfQEqXGdZOKNIWARF9IzQHKieWn7BVOufaxFjy9yYeZFTtLhm
	tQ7HGcu9KsXf4EjyCglZPiWFK8adFedOuVKC0dOzBZqZIAQlLnIQbxzRXYddNO6iYQLrrokTs5N
	/Wo20WZz4Y3Iu3Mc=
X-Received: by 2002:a05:7023:e46:10b0:1b6:b42:34eb with SMTP id a92af1059eb24-1c9b8c29d6emr13269914c88.20.1798251511334;
        Fri, 25 Dec 2026 18:18:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm52351519c88.4.2026.12.25.18.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:18:30 -0800 (PST)
Date: Fri, 25 Dec 2026 18:18:28 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Oleh Kuzhylnyi <kuzhylol@gmail.com>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/5] Input: hynitron-cst816x: respect touchscreen DT
 properties
Message-ID: <ay8j8JMdFdqUBDdX@google.com>
References: <cover.1791233147.git.daniel@makrotopia.org>
 <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>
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
In-Reply-To: <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>

On Mon, Oct 05, 2026 at 10:11:28PM +0100, Daniel Golle wrote:
> Parse common touchscreen properties and use touchscreen_report_pos()
> instead of reporting raw absolute position.
> 
> This makes the driver respect the touchscreen-min-x/y,
> touchscreen-size-x/y, touchscreen-fuzz-x/y, touchscreen-inverted-x/y
> and touchscreen-swapped-x-y properties.
> 
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Applied, thank you.

-- 
Dmitry
