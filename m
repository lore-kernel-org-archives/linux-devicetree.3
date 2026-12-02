Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187645;
	b=Z+bkb9KNevJsvY86qUQ7lxDTuMUO5Tjjuuaak7fBAQV+cN2mJmsx5jc3PsM6VYVDGo1D
	 nSIe8JyUchg/RtVm+c0eyfqH9Yy8kLFbuJHIp6SAg71fyQF9p1UXxRDg1mpTp1HOuMMY1
	 30VNF7J/r666WPMr4E1MLZLIFNol6ralSj6wYicqj9xTyDuj/skTIkT11enR5/vnAeKKl
	 X+Gh7bRLkBaZpOPZzdU9t15eSmP9MBv90nsepgZyGD7ESYKTQROayvM7nqnFaDd+uQuBr
	 bq5/9/mueemFAvEXZb8n0E9sJrzqWr2BzkGCghsS/haD06PTRB0vFkNtFbPFZTvESFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187645;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=K9KerkZD6nEGqpXKM3DZO7H68+unSKF+AN5LnnO+c0c=;
	b=FaUJ0CVBWm/z/K+PmWLlIBWlN5i5tuOHEmfE+p7qtZ9rD1ou4/gidGxbsv7aG8Jl80AW
	 FKkcJkLbvn7l//g47eydkIDMYvPQ6eHNw6VyEIN9/g8XtJIBf/8w79SZqvjLjIXEx+yxK
	 VkW6AYdkb7x/oAZw7ZJSqJIg2uPuAJZERCtzGSOKJM+UC/zFJ56Wk8Boa/+RztxuHWMsS
	 WKrUrWEN4J9pJ3HDhvjlH69rSyeZ0WyLM4uqTpqUAkH2O6e0Pnp40OW8leRcLBmK9gy9b
	 eqY7lh5Q9rW0/+xDhjtCUBVPs5nAtNIWqfA1kcRdYrw6KyR55v5gGO9VwM/tOlU6AgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MCmbSp8n;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADBE606A32F
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADBE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MCmbSp8n
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f03920c477so104668645ad.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187644; x=1796792444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9KerkZD6nEGqpXKM3DZO7H68+unSKF+AN5LnnO+c0c=;
        b=JiRNjP7MteAEg/j7D8qGDPsQ0dvyL9XPB9f2GFRuyEY0HKPetNTGFoCm3nLIWq590I
         wjrTSdOZt1CcLsx7rlJ+/IS3sKinr3e6YPKIv/15d8atRMhgNC2mvBX56VUhzrrfZk5q
         4kc/IAJjF0jMY2sBk/oXnrby92hgasCKuC1Yp5MBJIQEG4FeYulGAPHrbfM1Ro8JClBX
         jkX8nLnIT9t0CzY5sTYX8Mn4uaA4+hg1B3cb6OfRK8jr/RvOT/QrSDSqKL1Rg7Apt05M
         GxdLp5QMvKJN0Dt7olOdg5m6nNhSguWlcxMfF4b1vJyIwRssJddFIiZKco5TTKElD8N9
         0nXg==
X-Forwarded-Encrypted: i=1; AL+hErHM4eNlMRXQKFauMjv5x9E876irKaG+O0k2UPQS28odkzG4DvxkheB+Qn7Vf3ruIlQrGgr/kmy1d8rc@vger.kernel.org
X-Gm-Message-State: APuU4Z9Kb9cvd9uSKHBzxGnUtqoKUWJTyBjgxp1T97k/AS7Md2KEoHq5
	GQ1fQ7o7GIgnLby0EDLNMSNOP5kuAuH08bSNyD0LvBdAgaKPzBwT0uaMHcbT+XqjN4M++VGrO1a
	GYkvvAsNMTBLUea6yOshhVEToICxFqJUdRb+hTmgXtTnw4SvQzaUuwqC9Ww+piMjz89eF/leREF
	MZtkSgwttgU06Hq+RB6GISBBl0m7FNTKS3N717PuiOHY6VYdIOzhrvxza82ai4byhpT+jb5kGKI
	hKlnKnossDQXDV0wDW8AA==
X-Gm-Gg: AZFdTZc/esHxMLmlxIuxa8Q0h4vLLaGogyWQRYZUreIdnxeJ1OOR05/PImgRCaDiGNE
	LfTEKrd7xn2Fim77nT7PM6Dq1ZGVAjVkarG8Vexn3uFFZORdE9oK+p/7vfT2h7PZysS7xYGPZ+H
	EswQhTUmjQyf/Y6FJoAwHOuo4UNtLsWV6BU3WNlvgfYV56luOEuYfkh/aeomfAucxBWfc+/k1VO
	6xP2xYTEkFwZX6/sqnFUJSZxkhGe9nmHYn09/63o3iRxAlVb5KrywocrqP8Hhu/qq4b8Ao4pG6R
	bu0DV+bKoRP8hMExxB0grufoauz/hru4XV+59Ie2JyjMfkaTshU2pI/9hyR+ZyJKE/EJyAPdwo5
	OdhRcYJgP+Qv+Q7Aoor0BSMDgCR3oQJQ+NfI7qMpsWCu2AoEMZgSvrWQ5X0wBqrTDdCclC6UKHd
	ToFzyVAjVsN/le5WhWs4tMcNq3MSfZ9EKB8JGLeDw7
X-Received: by 2002:a17:90b:3c83:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5aa21c791mr3307484a91.49.1796187643790;
        Tue, 01 Dec 2026 21:00:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4062eb7cdsm25235729a91.8.2026.12.01.21.00.43
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so2761690785a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187643; x=1796792443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9KerkZD6nEGqpXKM3DZO7H68+unSKF+AN5LnnO+c0c=;
        b=MCmbSp8n9zwL86HaFsWU73+RGpstZveWd3bKEzqLHb4FJh1jaVQhm37Wp71e8Q4Snv
         2k5gf44/FTX+YJwji9Tn4r3VeVOBValCHBuNdMO+hzm3K8Ruh/r8TIix9UpL8f/oL2FE
         8IUoN+fKspTgxDGIzmFioHSQZE/L4pgm3+l0o=
X-Forwarded-Encrypted: i=1; AL+hErFfSt7X6WEXXFk7kWx2FrT8+pVkVNsadfkLZJKuHJq8ZCZOCb0PHuBCMNeyZzhua/ioiws35Oe2nbxx@vger.kernel.org
X-Received: by 2002:a05:620a:1711:b0:949:7759:7fb4 with SMTP id af79cd13be357-949ba9e258bmr7146502485a.39.1796187642472;
        Tue, 01 Dec 2026 21:00:42 -0800 (PST)
X-Received: by 2002:a05:620a:1711:b0:949:7759:7fb4 with SMTP id af79cd13be357-949ba9e258bmr7146496785a.39.1796187641822;
        Tue, 01 Dec 2026 21:00:41 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm3022620785a.22.2026.12.01.21.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:41 -0800 (PST)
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
Subject: Re: [PATCH v3 06/22] ARM: dts: BCM5301X: EA6300: specify switch
Date: Tue,  1 Dec 2026 21:00:39 -0800
Message-ID: <20261202050039.4062812-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-7-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-7-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:46 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> bcm-ns.dtsi specifies a default layout that is not correct for the
> EA6300. Also allows setting the WAN MAC address properly.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
