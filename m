Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187648;
	b=PnYy5/1qKk+5peY8GdnXioEdSeBmVcS+dWSKxdVXepCLzuxWFIEU2GX7MvC76X0MdeDw
	 1w8q4OzTWcmiAPMGbiEUIhGxw2nYCCeMqoTG5uaBhKSIkisfkDWSyB/8w1kWZxThoVSVX
	 aG77WGSFuHeOz5dOy1Er6Kw7wkFLCmbJe7B5Ts2lA3Jl9NqfWGz3Oga3RBOLBYEfVrt79
	 exTMcohut9bOKhqfMeSpwtiiFyKE9f180cqzelxmAg97jPCBxvKTmktsOxE1TPYc/zQCA
	 6Tq1F5K6H+bDnxnuJNsPfnYmzKz2V9BsReqmaxdT4dnGXgRe0sLbGVdbvGGWpx9L58g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187648;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jX7q2gSkJ6NSxND/kbvQtiCHo2lLmlA9ySR1Akh3pG0=;
	b=DEn2bxySQnAjG0HKOFZmJBnDEo7aR5WNSjLAi6I6Lu1o3ibIDORsjNUPnquEaHJ/XNKd
	 ZfhRaBGF2dezQKeNDWMWAKFbEge8Z+8Rmw5tZMcAUpJHPFO1SuCto4aEVFzcnTEIspmi+
	 4LVuiOfIfBFjAfYFungSdzn5cdxr9gdEqpAAd5tlXoTbjvWCVyIU4sJyzhAsSGXoBUDz6
	 XKfcFOCyFDxIBP15q1r2NrKskKSKZhsRWR9gcWQ5qhHKrHg12s69cY8cYQBp+79Xh27LA
	 siONGFJJ3MWUe1QI+9P3H1ElGxQhziDUlrYHCihl0spNJWO/hDdg5jdtlDBAAXNGVHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OnGNLclE;
	arc=none smtp.remote-ip=74.125.224.100
Received: from mail-yx1-f100.google.com (mail-yx1-f100.google.com [74.125.224.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F1D606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OnGNLclE
Received: by mail-yx1-f100.google.com with SMTP id 956f58d0204a3-677bc4704cbso14695970d50.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187647; x=1796792447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jX7q2gSkJ6NSxND/kbvQtiCHo2lLmlA9ySR1Akh3pG0=;
        b=OD9nfoBWHkiCPaue4SDOxo/KyydTAePiesC6470GNcDYdcJDGMpETd9o2yRSUan4uh
         5PI1LrdV/RlDLr8jd2+SXK/YgyqzQE9K4qjLjTuWCtOhEmEM0TJGfDY/8o4KrsKvGgmi
         O9+qPi5gF01rcttxzsTaJGJYuKPleycTaCllppIHdyuBl1wJ6leDKW58gRJE1bH5PAff
         1TQsiW1bzWZc9E69+j+I7VgJ+PaWAtvXNjLS2oR7mQgh9Hl/2zTF9LPpwKXajuUJWA1l
         9C/XORchbV8NV6SiAHnMw5m9WWVY4/UT+elk6Xjw4JLajKDlszfKZn7ArcOVdymGgEQe
         4NXw==
X-Forwarded-Encrypted: i=1; AL+hErHvBPPo3gXdFGve1BvuQZSOlmxWN7QRV5NBZMjYQVi+BoMeqeMx8COHgsLS7YmK/G/wTsnD/cmF8QXR@vger.kernel.org
X-Gm-Message-State: APuU4Z+ISwRzkwj0VtyQ09nKfG4/NSO8O+ikZ/zFAxM0C4eB0Wi2QD37
	7bXCA+Zfg0MuPT3kodTa+lDRumWUv3NLmRXXsyuUVTuJZ6YGsKMelqS4Aswc6dwM4VbJDKN4DI0
	dNBwQCGuxDvN6/yrQUKALFoZyCQdADQ0J6Lii23YMOmBnOPg6Kx2Hog6Z501i95BqrxvNDnnnpw
	AcX9tO/hxgZ/THbjiapz+kql3kp1a3Bm7baWydqYUwXBP4vGHnzjyUvvuNVBO4lRwvnNaBqCPVr
	uKt2kDETvxkGZzdCkU4QA==
X-Gm-Gg: AZFdTZcxdd35CMWQysmN+ZpAdPNefINoqRJ79Lju76HgVXHHQbdO3qZ7Snk1V0n0Meo
	ZtH7rTlUQ872V+q3jIp4LCXq/UIcJ+v/W3H1TMvaguWZpq1610jT8fKLt1mlxyh8BBbJgMA0mny
	Uak11va9cuLuxQTjDBJl8xIEyeYj9kdwHf7yiuEkDq7HzRGS99V6BbzsgSlRDrGY4HLGoSEFoPr
	rKgddN0SMXVE6zFqwxzZMEWB9sdEbqgunxDWcVXV+RPMkY9sOgLfrDHhYQKq/hIzDt5i09EA5Hc
	1Umo+y2flQLVVqSvu9D1rOsoFmHcjPRFBhANvE//uF5N+DLWGg70dEFBvouKvr3t16W3I1+J7it
	ntTubQhjNGyrLJPeumxyHDpVsDGMolh9xorjn/BuHsGqrYoKbMD2RJF45k9TptKcVWTSyD6tOl0
	bVzvRN6XOpUaTbeN5s0u1S/gMDsQorxZhn7sDu7bKs
X-Received: by 2002:a53:c408:0:b0:675:5ce8:f03d with SMTP id 956f58d0204a3-67df44c8354mr12387057d50.155.1796187646812;
        Tue, 01 Dec 2026 21:00:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-67df335f425sm256539d50.22.2026.12.01.21.00.46
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2c5f10ddso256358131cf.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187646; x=1796792446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jX7q2gSkJ6NSxND/kbvQtiCHo2lLmlA9ySR1Akh3pG0=;
        b=OnGNLclEupXXJ7E3QEeYsQ84IjdPtLQOQjd8uZ5YGabbv77kuncKuX0jmKYytRY9ym
         7VTFMX7lAQPVTWG09uvZf7q3auBdXSF3lohMKqQbI/nu768tkJGttd0C1KEJoNpVWn1k
         9oscr9EDODyG3TRl8hCYZEn/x/bD5L02kelHw=
X-Forwarded-Encrypted: i=1; AL+hErHzk1BrRzNzETXnEomjpJOv17AGp32f3pnLFIovaUczJdQojU+MaQp6LCxtaamrjZHGYtthUr1ttUDQ@vger.kernel.org
X-Received: by 2002:a05:622a:a0a:b0:535:2314:6280 with SMTP id d75a77b69052e-55d76a1d85emr719686321cf.17.1796187645902;
        Tue, 01 Dec 2026 21:00:45 -0800 (PST)
X-Received: by 2002:a05:622a:a0a:b0:535:2314:6280 with SMTP id d75a77b69052e-55d76a1d85emr719685671cf.17.1796187645527;
        Tue, 01 Dec 2026 21:00:45 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7888fb27sm322751061cf.25.2026.12.01.21.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:45 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 07/22] ARM: dts: BCM5301X: phicomm-k3: add nvram node
Date: Tue,  1 Dec 2026 21:00:42 -0800
Message-ID: <20261202050043.4062894-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-8-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-8-rosenp@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:25:47 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add it and set the MAC address for gmac2, to avoid having to handle it in
> userspace.
> 
> The nvram size was taken from a boot log posted online.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
