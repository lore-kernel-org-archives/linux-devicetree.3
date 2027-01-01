Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782956;
	b=h/K3nBoJEZQOLOMUEU6evUpVFUyayfOT5L7aGcZJS0zl43WUGq7BBvNKaPV+rxokTYMg
	 RYItXcIijppSBJjlsknNjJHtiL+gEFcpCOUYKFfyEOaLTARQN0jm4DogGPpL+aQJI2wTZ
	 tc9DJXKSjYENb9wh3WmjlNtFRHB04yOQ/Pt2h3ZSAz7xJewA/y1zGBUAU4TXulFGdc2rO
	 IM3sr18EwmpobeuW8RnM6okuJ2gxPaNgkExdcNHIWI8VHfghFj/h+Br/7harTx2T5wELw
	 9TOuSSs9B+9f7oSYkwO502CMIvg921NILoXVUN0+JELGVivvWfp6aserInvWGHN2PDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
	b=43Tvv6u6hfLURdeKM6NpgZSOIZzkPhOoP47Zw2Nf2bh/aaJzTGmz7oLd0lE+FeDszqHL
	 34odk152cXDTASCuFFSlPzFHG1kXS5GVExbfgiwTLcGr2dw+N/suDnkY+gVgM6LPRyJrt
	 njJMb1htUHJcVM/iaSOL7CkBAS9p1dMCtRN4Niz4acr0NaHyYLiRCaqb/kvE/xnOO+o1S
	 RstH2vdMHTk7FwVs7RtnqkRvP/DjRj4nwqlzod3bycQ1mRTrAUh1yzqRZ4CL8Ds/4+RL5
	 WImIGIf07GxQ+tgq8M5WMwcBxUyGR3U89THIJhP9b1H5ZJWGN1AtnJmf6oiyXOvPqlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vHrn3rIi;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BD5606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 05:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31BD5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vHrn3rIi
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso55985295e9.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 21:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782954; x=1799387754; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=vHrn3rIijTsA7Co4V8B1iGk4StveBCqYtDGaodRxlTblRAsOM/Zg+QVk/4ozucgwNT
         W/ol43bGLKf2VO2e21V19SAbo3ghm8FT2eB9E54rCAcQY8Gk9WiZjhvEIyZtp3HCmElK
         ZU3D/Llsng0KwwkVMouRAhZZfbvj1VFDk380o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782954; x=1799387754;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=qUOqy0irPKIvngP8u4HkUjoJo9QQopRl270hAnbQ/+9PrayfF3UffYtPhI+ZZ4DrdV
         bKwcbmh2eryOIMm+L3jHjJwVvenuVnWiAs2BOTq+zeRvN3cio9fgHpRaAB0u9Kewyp/T
         dQCcTCqUwNyE74oo+Hl81bqhTMN/tXiST6Da0Ih703NQYt/yEklB44HdBnb886JtR2Lj
         q2X2y16TWCLVFpNThXSSztWIWkmUrzKN/Z5N6kyugfBTaO7YHlQRlo7jyT1PoVTmGNZC
         YUIVXb7rOkK4OgWUSGp2JCGPdeFrid6W0eDR8qhEe7BrambF1ydOt/2da2oXcd8aJDWi
         o+cw==
X-Forwarded-Encrypted: i=1; AL+hErGSG8xv8W/Qkkwg7XfmGGFdWL4Ninbk1kqHH0yk2YhWMf3lF3KRpoPgYZDj6WyeJeF3tKNUc5Vv0D7c@vger.kernel.org
X-Gm-Message-State: AB4q+uFeZLP7rHkTlKlwwIpp9A3LRogwK5T+nlzMJF5/mPf9R6QDTMHv
	Y8xV1rCYRfZRz6fkH5kfeKhsqX+hjUZlRtExeGCKgc+NSRpIKAPBERpIO5hZQOwFnHg=
X-Gm-Gg: AZFdTZeGLOMvyG5e5w/jsrpnAHSOxeBpzP1UCFmHAdjZnIBzplK81K8ss9494xt65lF
	zMO3apQYnxcp7B3SoU4jXTh7rafLnvYqZltK/ke0RsX4s15ERqLX/0e1AZaGwogI8hopdixzSrB
	fQ1HZLKqZBOHzKH0sKyf+iQHF7oY1D6l6i4R67Gv2t9M7lHQZ092pihTXaL/p2QxvwDeeZiVTf3
	RSU8WtpulffDImYFo5mURKEzhB39D3zcrZphcdToiPxYP9POxCpQJXcMgjZKNnWyoBgRvdrZL65
	XIVFYIpNL8Ja+IVKz5CD+DwtXOIbcwC7x0jre0Kz+cH0zPmSh2BhyKZ59+FHiSugclj1MznnC8d
	dlNTGFPYn9bxTkjTJyu6EAinM8/tIcTNB8XVhEnLvdamZEuM+vFRduXcq/RVmCp3XFvwR4ZC1Sk
	BhplBVM45A+t6QsyvIj3sehHe2B1cIdBEg/TVvQ1y1khwmNDwck5XseifvOYAdWqbuJSm8Hzb/R
	vVLh3kAWpsz8a4JaotjUlbFx/CUBydlvNNk0vhBznHNC76x62EYGjd3fxu7XDcpA6Rdc8DfTjsP
	sWAivEwU8Q6xZeNxqrDxL3D6qp+7WAy2cqUY8AiOsqbB1QhRcm+11gjq9mwaig90OY+P1jXZbbs
	HoYeanFW0k5qlg8UnM22KZhTSCdocHvsfpwCjvd61HQ9Cw3oS/nu6S9/UkLQGG5aFlcZsBcywsl
	/gb11OFbyPxmPnDBxJRrTefewZOMBpGrxuIXMQtxxfxjHQcwfqn8QHDUIJ8SNwtHpWlTn6DRgUI
	kNpc/Nn0Pd71e+WmyWV5dAwgoQk2hoq
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr489444125e9.24.1798782954213;
        Thu, 31 Dec 2026 21:55:54 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm338379225e9.3.2026.12.31.21.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:55:53 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:41 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_3fgOq6G1aJuJ@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <179856772924.942462.14275840306563670068.b4-review@b4>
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
In-Reply-To: <179856772924.942462.14275840306563670068.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Let's make this a bit more defensive. Only skip setting "failed" when
>both "linux,kho-fdt" and "linux,kho-bootmem" are absent:

Hmm, II wonder if it should only skip on linux,kho-fdt? Take the following
example:

1. A kernel that uses linux,kho-bootmem (eg. v7.4) does a kexec with KHO
   back to v7.3, which gets both properties.
2. v7.3 then does a kexec to a newer kernel without KHO. It removes
   linux,kho-fdt, but doesn't know about linux,kho-bootmem at all

I tried this with your version, and the last kernel reads "failed" even
though nothing was handed over to it. With only this check at the top the
result seems more correct:

    if (!of_get_flat_dt_prop(node, "linux,kho-fdt", NULL))
        return;

Does that sound reasonable to you?

Thanks and happy new year!

Chris
