Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187663;
	b=WifRLIkW9/+fPS0QlpeVMAnJFnohx+pi8/ytpvB0aVTBgauLnX1yVwYybWBb2mICrGEN
	 Bc0maAtN3siYYz9J7iQaqAOuVmDJFjPYISg8ieeUimIgJZ6kB+lcYbJXd/qeKsoU86/dV
	 XfgzpOloFxUWzfBPg8Nf96hrRchgweTZ0y/btLUj9GF7FvuUjgJg8Zwvnl05ZTEpuHl9m
	 w58L07AljUrOXSKTPTbesIDE7rrnp4kf9b62HhtqVshxcWtB6xrYEZpLI8KTmlhfrDbi6
	 qvAjt00WRZYlRUsmsAhoz/l8Rnc52SJnW1f2H0r37ZjHq9KYTJGQGBHNMrpdBsFVamg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187663;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=IRGc0YKOka3Y87D0rL4XUnWbb5Maq1Ugnw/KzeStOuQ=;
	b=bUZqwvIR2+cqPdoGwPunvLpjlqAy4/Zi9YI/Wx13aJW5CNm87AVFjQxxjbIBhOykZW4W
	 IVpDZ8uFj+3ml4blNzqd77E2Bm0p11S1gheOf9KjB9wCantyataBtF14XHb0+9Pse0yqC
	 +mjJZclQdNM4C0RXTFsAfkBf/p1tWjLbXWSsOqPJbMDW2mgprrTtZRVRF2QyQf5ZaB7AQ
	 B84dDXDuB/+d933iPFE6JN5PdMl0g05QAqOIpBLBD16Mg6LAoIn7YBuf+8QpL3A2Ah1in
	 GCKAf9iolF9gQgGN9FhE/JDIa7FFrFnoJJY+uAncrbXLHGbpayfekhr/fh00fiyhC9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XvENbn9I;
	arc=none smtp.remote-ip=209.85.219.99
Received: from mail-qv1-f99.google.com (mail-qv1-f99.google.com [209.85.219.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69227606A683
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 05:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69227606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XvENbn9I
Received: by mail-qv1-f99.google.com with SMTP id 6a1803df08f44-9213f004a14so162516536d6.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187662; x=1796792462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRGc0YKOka3Y87D0rL4XUnWbb5Maq1Ugnw/KzeStOuQ=;
        b=pnGGi8AIRr4fFS2Q66QnLdK/c7dbzWrUm3PiwlAcxT1lAy1WR1Ak/PksBtT7+ourjo
         seRs6RHhpwR7k2JGISYRnIxfEhVrmvefBYKESFVmvHcdskXyMExDkMEK7+8TcSUiJn0o
         iHmrUt7EuqO3WcyNnhcpluJ5sD0Il1ylapk+kqvpqE7E+hWzrGfMKphmDaJKzzhkwOn8
         4MdHO74GlrMltjJybLuFrOfMaDSLU1Q9W9bUq/2/Fzk9SIreNP6LNjzQ8nn5oR4+QzzU
         Llp4Qct8p5fqW6rlF8qFe03ZqSxwhsga/a/fnz8DjYWlaxAXaWaUKLbloIdDKlDKDrDl
         7hvw==
X-Forwarded-Encrypted: i=1; AL+hErF4AdIC7YKhIB1Z3x5pGGHQFEYbQA1Trkpo03xSlifdIY+HHnKuKXhDrvsPrZDEpmZVBiFFl6AFRAkG@vger.kernel.org
X-Gm-Message-State: APuU4Z8oWmcvmR2W51Fuq0Z5h9/WG8AdAnMvMXJS+JEIwWOAIr6r979G
	cMfNNcfKyujb2ZmuISUA9srecoHVo6QYjjEkOYYg0AWsBfkSPQBwcD3kcgpFpTXFrM0KRGJznRF
	MN0a9EWUXJnr3zQE1XgBENgA7XUkKQf4NZS4XFfOeeklxm+oL85Uqn/dp261pJXsbtARJP56RAc
	fcNeU1DBi9E5LF8/W2iGBalfSvH118mjpxekXvuoIlwV6MA/6J0jIOoi9oqBSLIPjQP1QX7LINU
	yRCUkpAVxKjX8RDZRMjsQ==
X-Gm-Gg: AZFdTZeLFPvXWfKb/qNaPKFn9vMNpYFQGKNPPf9NgHEmiEE4neOQarxqVk63mJ35RYI
	BoqYWHSbkYBCjAk1O3lFhbhYOMCIaxKBNlaf+4ukwTGj+uQStGQZGZ6esAESrgB7MLevOZZboU5
	QtYQFA7vZWpFfV/T7CGXv2W43GfqnKAaxsTIBzkmLnaaRAY5ylTnmxKgZsuLp5HF3rScmFx585y
	Z/GSFg8KSybxFCg7evCF9YHQkFjgG8uSA7tbwdlY0+sNv5zni1nFVUAEP+OD0MRgzejo6rBVMxD
	IdS6UA9mHIS7E5H+qktZYwZ4Nu9WgYQLG/x0YWzkEz7pGji4zzARETsXPO02yoy9nLKV+RjYifh
	Cw5hd7YIDC8wyS9IwT76IEnaXbnYkkW1V0EjMWqbXrZ6uYr1dxfygXMVkAMeGGEvGv399bBrZsR
	tBlM6qH6lmWo2/lMU1stUNMh69sCjFOAtjB5cO/0s6
X-Received: by 2002:ad4:5de5:0:b0:921:7f88:9afb with SMTP id 6a1803df08f44-9217f889d2amr436836846d6.43.1796187662400;
        Tue, 01 Dec 2026 21:01:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-92134a2bea6sm2560836d6.45.2026.12.01.21.01.01
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55bc8181defso221010221cf.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187661; x=1796792461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRGc0YKOka3Y87D0rL4XUnWbb5Maq1Ugnw/KzeStOuQ=;
        b=XvENbn9IZes7VD9ZoJUaCWrXyH480wKu2R0lis8r8cL1T1SAUwekp9sIKC9x1oF9Ji
         OuZXLUKF/fSUdx3c8fS4dM1lXntjuKSR4uS9CGUH1h+lxv1bsk5sv7Sn0I9QDXYflK6n
         3JSTy73sC8Rr4owf5jpQZ+bspWjwUykLXgz14=
X-Forwarded-Encrypted: i=1; AL+hErHvRlM7axFJY3bY0mqoaL6eNvR8Lc2oHPNvwK6BfiN9YsRqBxs6nEF5/EuPtc04UMo2QoDVFTVqKmio@vger.kernel.org
X-Received: by 2002:a05:622a:5e08:b0:535:d4d8:eec2 with SMTP id d75a77b69052e-55d7693c653mr765732851cf.4.1796187661042;
        Tue, 01 Dec 2026 21:01:01 -0800 (PST)
X-Received: by 2002:a05:622a:5e08:b0:535:d4d8:eec2 with SMTP id d75a77b69052e-55d7693c653mr765732391cf.4.1796187660628;
        Tue, 01 Dec 2026 21:01:00 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm327292681cf.21.2026.12.01.21.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:59 -0800 (PST)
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
Subject: Re: [PATCH v3 11/22] ARM: dts: BCM5301X: EA6500 v2: add nvram node
Date: Tue,  1 Dec 2026 21:00:57 -0800
Message-ID: <20261202050057.4063240-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-12-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-12-rosenp@gmail.com>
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

On Fri, 20 Nov 2026 16:25:51 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add it and assign its et0macaddr cell to gmac2, so the MAC address
> doesn't have to be set from userspace.
> 
> The nvram partition layout is the same as on the EA6300 v1.
> 
> gmac2 connects to switch port 8, the switch's IMP port, which the next
> patch makes the only CPU port.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
