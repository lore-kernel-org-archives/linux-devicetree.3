Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187659;
	b=qeR52gMQxawGuR/aHbX4EMz4NWj72mcvW3mkwKM4UFZveR0zXWAjCcOd1A3/5irHjDYq
	 G20ZuvZE7m+fGxbfnN6K1HhfeDaGZa+0KDJRMweyHpuaqG+U2MK9Gsv5WCwI3EdsnEpXd
	 Y68abWaxbpKTxDKgymxJ+nCKjPXMk95rWsvwmGxKcbkiNFjTsDNj5WOpI4jst9Pse0r48
	 MytmsPAXOl+mCDSL70YFywgAapAViWmFm13pnMJlgi1/SkfMk7DnO1BISCo77H09fatiz
	 mYQbL0jhRimpENXvkMvUk3NAipMTAwQZ8gHcddE5E5vOpW6THu/5wO/9TY3778YhCtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187659;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=86YISYSNCVc0osSRrI/3uXy/mrrf2TXXR1NAk/MmUOk=;
	b=e222A5HutHdi+WPiCtK1QRlBIJqSF4ddUfkWXxIvE+zjCUWRAZKwFMWT5m88MRJ4IFMX
	 v3B/hSVFUJ+vfysHhmOfEqQrWqa+3wrYMoWPg8RcbSnfdXqwRTK1i0m67SDxx6aATRyBf
	 SJCC55Lq8VMWlJjWqLqjJUU7X1GNykH3mmSX3ZlAe+bycrt/ggn1jQrq1LGSAqonWmJNq
	 6FUpZmRHolRlJMknOw2VqQyJbEezkcAbIYuMUFNQdMx23TSrodWqrteDXEYPlH29VxEd3
	 Y/LnKkQQAIR7N3qIBQBHvKbe0s3DGy3rcuV47flN3D1j4t23gPq+DsFusS4m+T2qiRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IKPYF7sc;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB2A606A330
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB2A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IKPYF7sc
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8b2f59de176so8957497b3a.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187658; x=1796792458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86YISYSNCVc0osSRrI/3uXy/mrrf2TXXR1NAk/MmUOk=;
        b=eddYa83IL3sCeRUXwWo7uKjsvKJRA98+rt8x8M1anK+jqtRpN36ZBlFeHxniJPENz/
         rF2QujyYzC0hPbK3kZyNqKpUj+34tKjAwvCS5ODKeiPraV8QSigmDNevpSsNe3P0zsVf
         OMKk5b76H51+1wah5s3OyhVkYQBC+/uFqZUMKOYrhBZpPRbIqAOCj8tUPYqg/XjDi70x
         /FV3k4iuStnGiD7i8E3FQwdDkmS60Y+Qd91SWZzQkh46iisKQce2exCW0+YhAqQzwSc9
         P3HCC1AurGSmKl1lx2r8/IGgtS8D9SYa6b/agQ1D1I1HRtJjPlwxDJXbToYemAv9P4EE
         ZviA==
X-Forwarded-Encrypted: i=1; AL+hErG28VQd5TWQJVGf+d1Ue7ak5vPW+6zLsYLAxjY0Qvb7uQgSxu7giCY8vx2I1gfghNCeSqTtYqUZwJrp@vger.kernel.org
X-Gm-Message-State: APuU4Z+7COfT4wRs3mYpyxeZSLJaJzbsDe9SjAW7pldqzr+PS/mRzKVg
	6u1xK029l4D845goFxDTiAoQi+0z6Hkvjoy6TtAqiFAPt8fDXIxxlMkuxhuC6l8oklPZeJwsFhX
	5E2yA0QvjN/nKvr4Xx8lJDGD/pRwiX6uBFiaD9zEeBMiiFMjqVF7OKulhkhDt08JVIHTEOF2DxK
	CoDWLgB449CMNF9NyFypdjR5D/TZ7XwsDRtwCU7CORgK65kuEcKWeklqVLLyXSiFOTRR1hoA+d2
	eEHgXx0TUILjtXKiQ8svA==
X-Gm-Gg: AZFdTZd7FigYDdBbjZ97KYRPxkTdlBcQ+Rfs1R8eeB0Gg4FHNZcHUdlbuHt59w+gCcV
	pKKYEoLKnKA+fue3ZXY4s5HUJc7/Boa8wUpAFHUDArXbRaTzsTIgmtfEtXk9OXdOQ+lr4ex6SSu
	ORcye5ZKrKhkN9d1RFUWJMyfEFHjJb4UlGcuoI6RJJpadwggRQzO9J02wFieY33I078AlOu6gee
	5R4TW3/3dPtiNtKrGXBPv4EnKZD3spCbfaklXzHZChm/rqGn7/rhEnlmv0V7nSrdE7XZG9i3N8B
	4PQnZ91dbKOGgahcPlIUFyd38dYLf3jZEImgdiPmFqgevxPJpVj9ajun0HputGmY7Nlj08kwNRO
	I7bGI412szcqOEDQ/rqUbwNKLMlXhVh3XzysJHnCPTu8Xy8J4Sck0lIS0Io3bvXSPoK8hk42D/O
	JXTsKd1B7StSNYORtAY46DEumwn7iDzkpwXEB1sDTX
X-Received: by 2002:a05:6a00:1f12:b0:8bb:b7c1:aaf6 with SMTP id d2e1a72fcca58-8c87b4f42d7mr42244819b3a.12.1796187658218;
        Tue, 01 Dec 2026 21:00:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8c873937565sm216282b3a.19.2026.12.01.21.00.57
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9211604468aso163654246d6.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187657; x=1796792457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=86YISYSNCVc0osSRrI/3uXy/mrrf2TXXR1NAk/MmUOk=;
        b=IKPYF7scUUUakM7SGrv/u1LL26HyxCYc04/7QMoPO1bVBpmgLztKcEQb16cr2vJyGb
         XxJFxCnAmRl+3HIsnkMf41+6SAiXdyalHZlNl3BIktzSAnMkmb++itqS7bcDRj8ODrLb
         /bIRQauBMs7hb0mJ+COb9pR8MthI6V4t5+eeY=
X-Forwarded-Encrypted: i=1; AL+hErHwG84YCYAgYT3RNipcvIbb6g6li3TQMy1IRpzt2fydDGml6BFA8vS59nUrNEY6Ueu4GslH5tF3ySZ9@vger.kernel.org
X-Received: by 2002:a05:6214:3d12:b0:91b:d5d7:8c82 with SMTP id 6a1803df08f44-921349844c0mr769622356d6.2.1796187656899;
        Tue, 01 Dec 2026 21:00:56 -0800 (PST)
X-Received: by 2002:a05:6214:3d12:b0:91b:d5d7:8c82 with SMTP id 6a1803df08f44-921349844c0mr769621916d6.2.1796187656326;
        Tue, 01 Dec 2026 21:00:56 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b081csm338174766d6.7.2026.12.01.21.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:55 -0800 (PST)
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
Subject: Re: [PATCH v3 10/22] ARM: dts: BCM5301X: R6300 v2: specify switch
Date: Tue,  1 Dec 2026 21:00:53 -0800
Message-ID: <20261202050053.4063153-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-11-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-11-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:50 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set the WAN MAC address from nvram, which is offset by 1.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
