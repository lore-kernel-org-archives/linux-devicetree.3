Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187705;
	b=xdNwqGKC7FEdoyzHYYW4iQNOgGJOPDpZxkvTWYso3ILmLKknoGtM5vCcEZg2MzfpsMIA
	 88Wqhibo7grzgA2vjalwdUP375MP9tQz+fNkG7Wl2kB3TP+gCDsJkvuerKaHZrxaOsVjP
	 eC4Zyu/sRR/UVYLuvL1AFQvYBtcSJYZuBv/fiQgLbOTMVoZ7u2fTlGLlbGtOQ1WHF5sh2
	 MQEirOnOHuMQJjTeWCeX6FRqE1SCS5cUFuDl3dIEUSOoqmu852CkYeGfq1V3xbmjn62eb
	 bqBvnp1ZbSp729KZ+NLpYOzc5kGd3gHif4XzBnOSby3diu2glYOD/d4r3lXfX1O4mGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187705;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=bJ0Hs6LyC7IfnrP/h/HjxSeJ4z1YZlTxrl2IYAUDTiQ=;
	b=2lnnE4sgxufMKvCCcR0ZXT7yXdfSi8Oz++OCqkvJohm7iRHzSGyhtAsh71pgaMl/P3Xq
	 sK4W1ngNlSxh2RtQJr0Irm+ulb6Aj9WhO2xJI9l8bizGjwyGNeSJnUYIndMj8ofhT8mg+
	 D9SqRNEqtXtsT9Vl8jy/13lYQ0bvYcR/2ey73UM9kGEuycTdfs8BM+VPmZfHSD/8AL/47
	 9cXMROkK/Qzs/G3YP51ZDlSHJ81ji0Zjkql+aZE/gSUebuP7eVSMETkUSfhnhjIkoEKkL
	 casRC0eqsmENHKvwsMcxgdCOTCxDH7vkEEx4xW36PEWQC3s5jFsxgdAwgiaaalwuqGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DECJoN4e;
	arc=none smtp.remote-ip=209.85.221.228
Received: from mail-vk1-f228.google.com (mail-vk1-f228.google.com [209.85.221.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FD1606A32A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5FD1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DECJoN4e
Received: by mail-vk1-f228.google.com with SMTP id 71dfb90a1353d-5ebf39def3aso4703735e0c.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187703; x=1796792503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJ0Hs6LyC7IfnrP/h/HjxSeJ4z1YZlTxrl2IYAUDTiQ=;
        b=TrjslUrTj8yTzUJmUkxIHwrQY2DccLbLaTHRnJlW7w0ak2Zr9ONBjuMyR39LSliXRO
         R5x1xcIT8NtY4C3Y9bkneWhsPF+12KH3dlwYBfQbNDjAxsQSekT87mWuLwQSxvDpuxxQ
         9j2elvFwBwTCoTd5A1gcr/JD8PmQP6qAQSjWnFbuH4iVPmJN5e/vs+xU9WOMmmCDIrGd
         VSY7YxzhFfnCPyxJ2KnM2GE6w3mCYk0VpATCMYx4JL7wrWK41wvo+njVnoskiMolZZYy
         oTiEy1cCfFoEJlOrtFGoh95XzDuJ8lXAz+6m2+VpcCrjU50G14iOojiS0vVRVUWnJ7gE
         ue8A==
X-Forwarded-Encrypted: i=1; AL+hErFdTqy8oNmTuxvflBqgzyT9dmxxR/wpUWiKpJgSVrFU5x5GtOKzIfMHcOUJtxCFZVM92ftSIrC184io@vger.kernel.org
X-Gm-Message-State: APuU4Z+ywQloi0iIAJDRVCQye4KA8v6zwOL3vcKxWASrXad9InuEi9jl
	sS9+oQ152fBD9CSSed7zKpui9zatEiW52w2T0dt3ck/UwbHsrQKVY8/KY945kA1/grGyQQNJHoR
	IB5QDMC0gjirZdS3G3rGVlGG47fUqhN087JjcGiTeaeeYHjNFNPVaxUMTOOhdVwARJk3TIKhKMR
	VyR7nkcxaGSquxBEomObSdJtdbVqYEPnEPScFId/DGQVbY2kudZOjtqOWHbId7dH/BoBqBuieD1
	HmP464BCs3HHLOC/1TjnA==
X-Gm-Gg: AZFdTZcKjkHzU/J3y6keTqOcTEp1o25cMHCtgRq9zlqWIt0UrzFdvQYCum2GnI+jEhV
	Q09wLTFSmfEOvGJyJFhbLpMrygZ0rY2H42dANZuSBVOrMPKDrP3bhSVh3+EaYkD9ezFIVqbiLIs
	jbJZtcaJCWbp6IMy9A0ukTaGnRtXPbsEBBvC57UqW7S5/RZAxaE64YfJxABVB1RJDMEchlNgwzT
	PwatslXjqNCp7xn2x+yvS0lJSgh0ti1Nr4av+crb2kbdBFs9sewGohZ9h6pODC788GiYLXLo172
	LbLW3u8DkwPWbrNkGMsxtgzbBIH96YvMKpJHVD22bhJZsY4gNpyYkmnbLZ4oUqgjeLrRBaDXo48
	/EPw7xzadhVisTqD7GVnj2lE2UuDPOZrVPBa86UY/bJJAIL2D2b8txH9pPQMimzif51bG971D2k
	CojCnc7hMOzpWkV859+1d62oPP2SZ9zsHDc3ug6FUlYkk=
X-Received: by 2002:a05:6122:6603:b0:5ee:200a:8cda with SMTP id 71dfb90a1353d-5ee8ae89d49mr23253333e0c.7.1796187702736;
        Tue, 01 Dec 2026 21:01:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e14451esm3019594241.11.2026.12.01.21.01.42
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2c49c3d9so164344311cf.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187702; x=1796792502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bJ0Hs6LyC7IfnrP/h/HjxSeJ4z1YZlTxrl2IYAUDTiQ=;
        b=DECJoN4eaPr1+JF1w2D5/5Qjj2OPzova3czP1KyTkG4mQzO/apL3D/7lszeKWCwry+
         9+CO3veOuQUDuGGKRj7TN9fktkWpoOXkTj7VFXQVF0aXr9fEYETHx8H5BBRsYm5Yts7M
         7VpHu719YIdOa8K7nRv9EZeFagjrqpiS/qTv4=
X-Forwarded-Encrypted: i=1; AL+hErEn2OdahuvWXrJwf0Cj4L7PIqtJg8xpI7R1x6GPGbhx4fg5bLALNoHQYMFQ4hLUQdk2ioG2s3Vb3PzR@vger.kernel.org
X-Received: by 2002:a05:620a:1d0b:b0:93a:2221:5460 with SMTP id af79cd13be357-949baa018edmr6930774185a.40.1796187702109;
        Tue, 01 Dec 2026 21:01:42 -0800 (PST)
X-Received: by 2002:a05:620a:1d0b:b0:93a:2221:5460 with SMTP id af79cd13be357-949baa018edmr6930771785a.40.1796187701664;
        Tue, 01 Dec 2026 21:01:41 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb41c105sm3027794585a.39.2026.12.01.21.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:41 -0800 (PST)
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
Subject: Re: [PATCH v3 22/22] ARM: dts: BCM5301X: enable GMACs in boards that use them
Date: Tue,  1 Dec 2026 21:01:39 -0800
Message-ID: <20261202050139.4064293-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-23-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-23-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:26:02 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> bcm-ns.dtsi enables all four GMACs, so every board probes and registers
> network interfaces for GMACs that are not connected to anything.
> 
> Disable them by default and enable them per board:
> 
> - Boards with a switch node enable the GMACs connected to the switch's
>   enabled CPU ports (port 5: gmac0, port 7: gmac1, port 8: gmac2).
> - Boards without a switch node keep gmac0, gmac1 and gmac2. Without the
>   switch node, b53 does not configure the switch and it stays as the
>   bootloader left it, so which GMAC carries the traffic is unknown.
> 
> gmac3 has no fixed-link and no board describes what it connects to, so
> it stays disabled everywhere.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
