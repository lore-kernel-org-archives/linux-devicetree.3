Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187690;
	b=rPTRzneWHMu2MPbgUo0v5mI6pIY8JqlWRy7Rn0YYdFFMvrThQCLW47pobd0uE5nPrUJb
	 pJpErg3ox/JHQidRPcPbZeW4C5d31jE3XjGEwtQKReOaXtINA4iO+GBeayVTEodTAMzJ8
	 yGpixqRmcis6bBPBpIR+lA8+Ni/qCbhnPN9ehRZu2tv0EL81b4AF45SnZgD6adBooVfaJ
	 fqilh9eHp6xQRTM6Qns6WvV6/pEyRhcTARiSo/o/tBVywP6EFWgS1e6p+kCzGytkAA0MU
	 mqBpn4WZKJ8ZR0KR8xeT4+qbUOWuGET0EovtqwVs5E/CZ9m3YumBcbCr+lql9eOSxFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187690;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=7KLS5XM1XcyAwhaM2hF9rMYQrcNj39mCUrUpwF4hF6Q=;
	b=YVyvGs3j+rSM+suK/gRBDYh/snvRwKaA9IDzMtyK//uNMmIZmZ6M4luaSzPhhrb+MMPp
	 I61DWGc8zS/RKoJGmQZZaFz9NULuHDdZLnG3Grzxk9m4dMwWbq3ks57pP6oKbdEo0vMKr
	 7scrarK7fdnIt8WREXM1P0gvPSnxs1VMCJELsXr3dmNBG0qc/hI3q2YuCQdMm+5z91bfC
	 TfZtEs2cmzD3vnisBeg5rUH+JnM6EVFHZnkxxcdJOyX4UwgsfQ5U3mzVXRAND8M67s9yi
	 T8YGnS/zEuUBYmTYhfVJxnLJCHOho87ocQb6d/9KboEzrNT31g5VybduVYEzCwQFRWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Pt/GJPPJ";
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2FA606A335
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2FA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Pt/GJPPJ
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-385c497bf94so993990eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187689; x=1796792489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KLS5XM1XcyAwhaM2hF9rMYQrcNj39mCUrUpwF4hF6Q=;
        b=k+TlhzBRt2l72xls6QOr8oCX+KWZTdVmDuxbCtZacJnPVJav0IMdHKfT47oGJ/wr/h
         yWY3kEu5HGBi4qs+/hFstnPis3qB46xJq/KExw0a5xnpYly8ZZKXZ6irMZGpj3Ey/vcb
         nbi4NVGO2OvK8rVD9vIeZevNfKryZctq6cpyzx7LaVsEj0q17dbJlbwLci7877GfNh99
         IvWA7/yqFarzeOgjJmh4elDQ/+uvJcKSsipMzlkNFIza1P3yKRLtC4+XpHX/WKiRoRWI
         ciz8QRyQwlAOI/B67W0tGJ4yInsjXLISuQvmOwbvDFc7mdu/VNGceKqe8vgCzT5zQFc5
         PY1w==
X-Forwarded-Encrypted: i=1; AL+hErFt+modt7fvip9LPZqZ8LnDuJqe/St7Z2tpzAhlsdUOIgoVntnOCjTXzzg3dkjwXpX0wu9FhE5oNuTz@vger.kernel.org
X-Gm-Message-State: APuU4Z95BcL5ebxgjr/ie9c/p8la2aC5Evzswa0tHp3xvmcS+v3Xshga
	LdnZUUjYjHynJkg+5tkpUOT1drTHyGGyDdaJJ/Tud8RlLcMGz6D3JZ4MX6i2PHC6LD48eJMFLf1
	Q7UNWmPzp6560j9Hq/x5RmXzhCwHi6KbLoQMHY10pB+DTOeA2WcGjVkG1PlUD86OdobtGxGx8Sd
	+1KNmsHQClI+LpDT7pSKxLgItb02xDBZqaIEgQ/MbB5inXu83m3i8qhO7rC01rXSLOudTjoD2Vr
	U147SEBnyv3zwyDelXEEQ==
X-Gm-Gg: AZFdTZfkm0aGv12gbVETKOP2PeWWPhmZZu20HpHQxJGm9UcFNw0kOCk9UjGOgAdP5Pc
	xoIGhVTFma7/hmD2jhqgPRShzHdCWyU2aoviuwRBYWHmwcnifll1+nfOkG/EyJpBbsIuLq7ZNpH
	pwcsm+IJUf08oy7BUQEgta7dDh7G+Kqeo44embhsGfbVxnByLwq/uAO91h7+Y7HRBtL5kdfUBom
	JONZKGUvCUduSMGgfENAqEhgF5TMELojCtUt4y9i1wwV4KLvKeLybx9NrqmUaZV4B7DIhyHt0h7
	2KJuhyev1nE0QDIeLzAPbMVVQZGjU9sNudlt1NdX9eBzNf6sag7TFzcsEDXzgaHLkozK0PtZtPx
	FvdMd2IWIQIg5xcvO1SHZBiCK7v3TY4DyLObRYwT3vXlsu5xblllxLpP37fe+l0tFGCpAqMrMMs
	P5T8wBr/WONGzseshyNuKnKX5LSvLSjc1ACAE4tcSN
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr40595424eec.6.1796187688930;
        Tue, 01 Dec 2026 21:01:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385676c6aa7sm5974073eec.18.2026.12.01.21.01.28
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso1695548885a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187688; x=1796792488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7KLS5XM1XcyAwhaM2hF9rMYQrcNj39mCUrUpwF4hF6Q=;
        b=Pt/GJPPJzahTDp8xMDPPPDI/jQWf4UZbcCwoHo6m81YyEpyrsNPPnlKNPL6dSTX5T1
         a1O1AAcEUAG96wbQl69vau886tCEc/sRlwN9W4pK1mCx4j0FT6WbB4BP51PFldc5pYi/
         BibpZ3cknHS+eb/mYSR8UEHcvCSF5yS6jJ7zE=
X-Forwarded-Encrypted: i=1; AL+hErHtNGrYDKKODwfmDfoj+CepORW1IRXSXzbc/79Tfo7BzPapFTow6+uuqK57qnJ/wY77oYao5OtrAvMf@vger.kernel.org
X-Received: by 2002:a05:620a:40cd:b0:949:73f3:83d with SMTP id af79cd13be357-949ba9c6cf7mr7749679685a.20.1796187687625;
        Tue, 01 Dec 2026 21:01:27 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:949:73f3:83d with SMTP id af79cd13be357-949ba9c6cf7mr7749676985a.20.1796187687197;
        Tue, 01 Dec 2026 21:01:27 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bf848dsm344547556d6.44.2026.12.01.21.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:26 -0800 (PST)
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
Subject: Re: [PATCH v3 18/22] ARM: dts: BCM5301X: Archer C5 v2: specify switch
Date: Tue,  1 Dec 2026 21:01:24 -0800
Message-ID: <20261202050124.4063918-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-19-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-19-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:58 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Use port 5 (gmac0) as the CPU port. No MAC address is described for the
> board, so gmac2 would get the SPROM fallback et2macaddr, which these
> boards do not set, while gmac0 gets et0macaddr.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
