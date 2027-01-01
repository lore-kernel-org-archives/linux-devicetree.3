Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782968;
	b=UMCPjDp6MZZInLRnEmkWLdPjjC8l01psmcezJE4F2CX/XVVwGcK1WuTvxR2UcpNgwt+A
	 VoGJaJC8HpmjaP697uYdzj6HfW3w8ho/BggOghL2ti+creiy5dISxQF+3iJQtn4CI2/Qo
	 UfSaxUVeNn+EaQQEeDtDoPVlwIDb8t3iUILkThVo7SpCXdZxezh3RUB2JaatVbjFM2qLJ
	 2sP2PjQneoOZb4gIef4efQ+DG1M7X8SUOqPX5vBRyFNmnRUJGTygpRP/CiYkwbw2Hj4dn
	 cKyRMyYB1S3+41x6PEM/EMtXBQCkg0kPOImY2TPDsl29LXcKxSeqUIly2DAk4F1v6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
	b=ZIIfFEalnCNizXDcGG3mfGpjf2pQEI2p1nA2I53aa8wSkjFnMUSmXoInrXjpnyQqLqge
	 RMxnZkFznxEY/vb35bmhPb/pjX4eQtR++0s7eAe8wN68UfmdkpLhkB5M74ZJovfHmXO0k
	 PbRgYx0S19qzYmDKgpo09LZSB1lxp1/jH7yPWAowkdWObma4MLvtnbJjb+OTtd5/tfihr
	 OWnsEli8WRG3hhzgBjqrsp1GPCfi0du0Yc8mdXOw387A7U47h4GxJYJXJ8Y+bZwOxovXH
	 B1hOUPImV28Z/t1X+PYSsliyLDlGMGkQyAi5ga3Lx7ElIpamnG3ILiKCYQE7GgCsp1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rAAnRY1k;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274A7606A68D
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 05:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274A7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rAAnRY1k
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3363498f8f.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 21:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782966; x=1799387766; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=rAAnRY1k77/WIEIXny665+9J67HeyiJRzqQLLu3vCZHRAinISSXNX2/xS3kTSIiV9W
         yJkCSekWf/GPfNRtmafwBMP36mUeRM7GgRUDzn6IGDgkRurGP6qp2goqgcULO1V5eBax
         bRNvM0SyLlsX2PqkplcmLebnKC7kgAtgQu1Nk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782966; x=1799387766;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=FLf5azTZ1Fe7b5MfF1iO9myc/3itRZFyDINAjEwurXieDQZmlI1jX9bMWvzEcGUuej
         PcZlrtWtfbXYVjfFrqgqMsnwE7WUlftj1mWKXKVJNa/5dbfM+UsjIzt/b3VAcxSpyIaO
         yocEofZ4T9Gg05sD8MTvi4tSldiIR0EKmP0TxEcYvOa4fW+0PbdRAwlpiAHbC5dJ4Uy0
         sPK+qmmNr7Sap/NSpMg/B79k0500rvYJexAqGwB+uLLSpVonamqz2NGmsGA+zPbNlSHS
         BFS1VPOt9NqQIpcjhsIDdFbZggzkFa5s1VxWAx3kZmK3CcsYQQm7ihcvgJKQ997s9Eem
         cOAw==
X-Forwarded-Encrypted: i=1; AL+hErFDS/uFXBjlcKk4/B3HBWHjJQ90ff3Uhw8dk1/nKyfXn3GYvMbtzu5M0OukBAYGUwufTM4Lxxg4GEE0@vger.kernel.org
X-Gm-Message-State: AB4q+uFaJR4lBR6TG0au3csEXnpbpDzkBeQ65eccKOol4kxSyCEZgDSy
	QAXLbBLbFsZJt0ulkvtg95XEXFW3Bm3gXtBG9hj8JxG+8kx0VIQt3JgdTdcLtUOwpRs=
X-Gm-Gg: AZFdTZcqaWMj29k5CopdhaCtB5WsJ+abExu+kC9A55mlTKr0LHxSQSdO2nP8k38e1Ij
	7u+drBwe/mwG4f+4gUooCNgLGizf2LGZeQ6T2+iMFQC5fu9Fc8pxZuqqTfmXI1tgOsADFVRAluO
	9TA4IyNOgoVPJYDip4LhmjxoB6OS4GCnmjGK1jXxScg9W6+f+rEdP9Qc4mLxQanexxjMpyFrP0e
	qUg48TqZFoL0zXkpYt9IBtUdwWhBno5bBJg5uPqyxkJBEng9c1j5OhsS7hJVnMr8XvRKU3he8CR
	Td9C2k3XdG5VYK6vfzhSHjSAmCYNwWEi/0qUixiqYc/M8DXHAf2sEEgupzy5XTml28bWbx7ophY
	GysiJUtdr58pv0l96Rd785F6jBDKEWaJCaaCfq3enRC2QqXOZXFlr8PPyhaYd1Rmj6xTDGNFVme
	htt8Rqce6/wbN9oELM6p6SEulr1s1+6sDk7IzBdEki9s9+I1IkA1HcYZAwnKVO81RQXk47AFWbE
	Nny7SEelg2wIbpeXkz3ASm8qF9jGaLuSQfdoLCGotN18M4qAEtrXKSc24hs4Sp0hZCmzh0D588/
	k7wRjNWj0ttCTF0NASsB6MTZNtw6LHOk5qbii8ERkKDrBImJA0KoChkMA8nST4rPKesp3lK1tXL
	662qrQkH1G6KgUiMXm2Ezoc7EAL5CWmM4kGOFIG1FarqYVl4NXCDbHmzaafPFwXLAtg8YrNYE20
	rbiaYbVsix8NJJwoMqxTSGh+uW4dJ+Sjdm6cnzSRUDhWAm9fHkJx6cq4/QXTobSLs6VzO8OW/td
	Z00YkuIKhg=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr476461475e9.11.1798782966627;
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm736501655e9.2.2026.12.31.21.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:54 +0000
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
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
Message-ID: <azc_6tdYxOyTBCbz@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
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
In-Reply-To: <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mukesh,

Mukesh Pilaniya writes:
>__malformed__, so a truncated reg or a kexec from an older kernel that
>used linux,kho-scratch leaves the handover silently as none

Agreed on the malformed case, I'll fix that in v5. A kexec from v7.3 should
already read "failed" with v4 though, since it does pass linux,kho-fdt, no?

(I also just replied to Pasha about this in some more detail.)

Thanks for reviewing the series, and happy new year!

Chris
