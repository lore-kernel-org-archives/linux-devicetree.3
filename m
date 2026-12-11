Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007725;
	b=4pPphH1/cgjzKgQbYS7elMyTsJRHDllZhgDrB96tjZK1iDrh/99CgI1iPjvjsSEhD37C
	 QeS2sNeWltLZc0GCpILmngk2Z0qK/ZndOBfZG3d+jTbG04dhedl+UvD3nAo+kJVhWRU17
	 6glnOvVwOa0PPJrnCQ1u83jSegNU9E8/AfRkde7ookGXRTtd6xG5BN6vC9Slgs20vW3Ew
	 4R6AjP4qv8cwrcDIy1P+YTiOvUHxTiO0RhzbXj5xPVi/xaTd4Wvuai2ZwsBkELyIhIJTO
	 q/lW6mOx29IafVxerU7CbogRcGq0VuzfnIu9Zx5Nox2RsWC/SEW/vuxX+MMSruBN6dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5fp1EjVUkaE8AEYWbS5dggh+UodhynUiPx1tvVXOrWA=;
	b=Aay59INdYl0z9jOqVPoERAGOOKo0vwi+wRVOvkOoxdvR0TMroCjBeAc4e2LMGxg4l6eo
	 pO7INHMDwKyzhBga5dYVaRQCPD17FrVhBTJ9BbIDfOc+DYt6k/O1ID1umpw23dD27wE8z
	 jgivZQ6UlWzasKbFetYrt0odTgPbijV2T9egeoQR2Tbn15EgSwbLRtufgMwvxyGBDGZ2x
	 HQZ4Rr6zo/RO48ZhsmSyM+o4XSztR3mFs3+SFu7/vHkz+/ZBm9WJ2CTsk58K5+1hnxHVm
	 y6rF+Ll8fhow7en075oyVvu7kc6dL/3864i98DFJmJh124aR86/gH59LmZWJycC8OkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEdp7eXC;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F202606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F202606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEdp7eXC
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so528689c88.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007724; x=1797612524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5fp1EjVUkaE8AEYWbS5dggh+UodhynUiPx1tvVXOrWA=;
        b=pEdp7eXCq2cryvz57A/Zb+5U/pNo+lRoY/Vo9eIrptHKbdeDKoLmZ1yZnxcgZCg6jp
         m9WgdFCzw4wjm29EN9ZNaxjZuTWcR0CfYIGdaG48Q0M0UanqV5S67l+ED5q3cr2LyhBz
         6lqzdzRVGmLfZSwvVRqe15+EDicCsWOHhJpMDNwBFRRqS0B4oVtJ/xRv/scm8Lr834fK
         BnwIJr4PEU8cW+yw21GZxkMUUao2upbwYzVGj9XGd4SEO8//hmaS3hpnQageEjWgwrPt
         lT8i5bQaYBFFwz+P724kSyTv3uJPEXqTZK5/nP6wCYtnDiw5HXm+jNX1tiQ8dWKT4p7j
         e1zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007724; x=1797612524;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5fp1EjVUkaE8AEYWbS5dggh+UodhynUiPx1tvVXOrWA=;
        b=oZiEWxvGPnbCnaFDuncIttT9qvE9FuHoWSb0Zgv32PipEWk6YwHaA0xAq2uB8oXbUv
         njjs8ew0/6dLgWIzCOIn5hmSakR0R4RaOTgbrEGWDVmTFuDcrtD8W4Jwz85Klj9H7vCu
         N/HbhG4JaEJ59Q12himq9RaTpXJB2Bujt0++euCKanMeWge0W8mEy/NhEcF4AfO5GKGn
         +r6Zd/AN2uSgq+1JJ+PvJMtpdeMFajBe7BKsVtvsk0alpDYHzMbqP7f24lpFLWmAwUmO
         M2ehwLM+V4nyV6+XJNofGoNM5GrBKRqQp0SlJ27ET1sqT2RWB73QXjq8ge2oB3quTLCB
         SY3A==
X-Forwarded-Encrypted: i=1; AL+hErGncrb5OkHc+dFwMPpXY3wkOOI97GqbSX17wZZH2ToL3bslEBhzO90IYtDZKPHGIFNSJxifsOvBsuEa@vger.kernel.org
X-Gm-Message-State: APuU4Z+5+JSXWDAExJSpjj9+J0oUP2xWy/Qv8Hoy9aDQrf4zN6Y4g1ur
	Dw2b0g8eIJK4YqkMNjer7KU0dgv5Exmn1se9ZMpWI7SO7faB0upaLCNDhPTqEh49
X-Gm-Gg: AZFdTZe7UqA3CH8KEBGDVhp/s+OYypx+6wVUyi4ebOy7cD1K0ByzngP7oGLBrtnhqSM
	m9DhVKDtDEEhPaoOo5iA1pPzLwOAtLu+y7VxEEe6O4/DwAs48ttFJO0uzJPdX1exR7DHxdl1FHI
	3VJkhxX2p20EquT4jDTIe1FpsKnFVtxLEDqXscnrP+jsEOEVKPXpGS+8WpXzvMBh3ovjY9Ik/uW
	bxb5V3zwFaAM9AVMUOBcHMCmUDCztM11OI+zmcKpF+zI8dg3sx1yKvnNeDTeOreW27FXtNwf1iu
	Ct6rKqAOD84iBKp/AfSsZTdN5JF/ehRLAhaMfOmQ0b/u6g025S7Bzvjamh8TGB1VjLia/tanM5A
	pMikjIafIXDzVGcnyE1rE67nKQcRrEG1Vn6yTZz+7WbFistTNLsD2JPJH1k2NDYf6qZnstw84uN
	p7Jl4OJNaOZ3iJIxmBIVBAgJnVK6HKH7D0Slaaf3Yq3YJBGHnIE75ZiQc6reknPh0jS4lq2N9Qf
	X3Kj+jQuv+7oIXhWDCurjgt5wpMz16Ww5M7/RusLzo5COcJm6wP+ACEAd60BM7LRu/3zoUf8Q61
	5QGEaTNKS2xT4GCCyBXGnmDr30Zq62wTLqMP
X-Received: by 2002:a05:7022:ec4:b0:1b5:e787:3178 with SMTP id a92af1059eb24-1b614de9ec1mr3359811c88.22.1797007723931;
        Fri, 11 Dec 2026 08:48:43 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61f4f8786sm237399c88.13.2026.12.11.08.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:43 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: sashiko-bot@kernel.org
Cc: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org
Subject: Re: [PATCH] dt-bindings: i2c: img,scb-i2c: Convert to DT schema
Date: Fri, 11 Dec 2026 22:18:22 +0530
Message-ID: <20261211164829.33871-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-263381@kernel.org>
References: 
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

On Fri, 11 Dec 2026 12:25:56 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: i2c: img,scb-i2c: interrupts ordered before clocks
> --

> [Severity: Low]
> Should clocks and clock-names be listed before interrupts in properties,
> required, and the example node?  DT binding schemas and examples follow
> the canonical property order (compatible, reg, clocks, clock-names,
> interrupts).
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261211122116.279507-1-ankitkhushwaha.linux@gmail.com?part=1
> 

Hi,
let me know, if any other changes needs to be done.
I'll send v2 patch including above fix.

Thanks,
- ankit

