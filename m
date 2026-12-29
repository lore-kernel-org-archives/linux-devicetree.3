Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517325;
	b=y5M8TBXjDF+URp7Syg2vIrbV54pgcsXOBkP7LZREcjBqzkCbxi+9i/k5IbSdBy0Q5HrJ
	 9/ozGwObZykbw5dDgfDxXJhHgM8ehEpWeF19h5l+I3CTlPt9oIw61PfhOnf069EunKYUv
	 DnfGTbX8DafBbPvB/jrAnjmwrayIFyUTtOwtxlNPNY0+JiloOQC7Viww1FFkLLmb2UyEY
	 p1okAcvNZEZx5V5g5gvSqV8jE/XOlFZUyOZKTgQz+4urNMW4T4rUWqP/pD53LFy1KA/jg
	 Fu0ta6qkIpZNMc7+CY0x4n7P8u8ava6Tpo+rr0ljXo6kYvX4Pj7SWgBqM20M1gksiCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517325;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=UfZkDVt8QSr8s3JnKJIgscSF0GQ2UeBCgw6HavwWlX0=;
	b=287tUANwFex5Bwth4FdFllb/idoH7qgpC+z2Vnn+qTudSfiuQjzCAfLlLIbaS76M2S7g
	 gQ9Bxb+EqzZzTJeQXrsiSm+huo7/sMkWduJ/U2jsMown1U5Qh7qzGkI1QsY+xVz07bRvM
	 UfRZDLKOSOxhRIoYVfQTgKbMZQ9xX8DnGjPU2Gj/IrWEPQmQX0aowoJR/Aj84aMzDx1Go
	 FyJnlJ17IBbffetW6PmAbYJntc5aMotFsZUDGEGZoI5h99PTCX373MrEhlEC9UaIRwytw
	 omQ/u2bgraWluuLoS6fAW3DgsozubIFAnpaU0tn/z0pFMT9sxkn1bI6gJfWLpjBY4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="EGGLt/4U";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8EC606A6AA
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8EC606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EGGLt/4U
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso568837a91.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:08:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517322; x=1799122122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UfZkDVt8QSr8s3JnKJIgscSF0GQ2UeBCgw6HavwWlX0=;
        b=fKnh2TWRp9sbBs+w9Su0bI9kqWOXgaSQy3uxX6tgGBbQDY+NyfXIwwtWNaEApeubO/
         cBFKxyumM4H+zZLlhJR6qV5E8J8xRcI1iNxxiO1KGEf+M9FETqDA9T6qVm6yVFar/OE9
         NsK8kvJPOSpwkOaNL087PIx6MMfpKoZlWtX6FoEQabdUlyQXMjnkqjl4reViOPcXnkEA
         lX+z2erg0EHWj61+76AkjY4Nge4/pYAcGtB3fpiCuaCY/V9pIBi4nKs/5d4eNWgHQXwI
         a+9KbNIbJ+/RJF1cWpTc4KNuRzxylN471RxLCxlXfyCjp5loadPJQD+86lfEH2BoETUs
         KQ7A==
X-Forwarded-Encrypted: i=1; AL+hErGbi+gBEqRPsgRBglPxQFXOHAt86KlfdIEPJTMH2a4SoVuI+Gn+CSG8R2PBk+aWL//MYtGeXT9w6VJ8@vger.kernel.org
X-Gm-Message-State: AB4q+uF5HCMO/wa3AO3fK78bh90yg50haYVGjne3L3loP8LmwdjOAy3w
	+Wcm4OimxQMxpln/bvCwzCbK9H5z6blN5wdY5dKQD/9jNiEYxILfyrCLn2t8Kk4qAWpAB5fvZSk
	heM3sQ5LeN2coZfAbzHIiQnIONvD6q+HVcQsS59ulCHaZp97ki3xCnhA7wfotfbX5GZJZ81wxsM
	Xc5uTmeoPMo5drPRuB4hrraGzN6QgcyShuMLQ1f0Ubg6oJuleVj2Ao+enzB9zn7DKDieYyAOi+y
	1sk47D5Lc+YRnk12TUPvA==
X-Gm-Gg: AZFdTZddTc4QVpVU4pxCZk5VAfa+le0AJv46ONBKkM12gHBjknUdoByvTB+NI08J9Kk
	msiNEN4dU5T3MfFY+sV+sM7sw2O4iXGDClbVhl1n/xUqxOfU56u5ff5Apy304k0dRQIv/u2oopV
	G1DOdJIsGttjAAeasEeJrylNBWR1ELr99rsnU6zVXbGU0SnVfttBblDiD6RDUIX+Penn9sVmOT/
	LVZRGgFA/TdFZ8nuzpiwDP6RyqVwUyU4zthlQkvlQ9hCwC/l4qrKoVGKULaPCnK4pPrsWllm/s3
	KTeEuBC6OTB6ShyqegbTspvOMOnkDzG6UWcNdnHc+Ux+xOvMhSkoKHMoPqCn9yds2wPwOVVytAM
	5PZK7voeKyr+D+ylbR1k8Ll6fha+kJLq3gld7bBrQzMuL7/Ka+F7zFrf48PxS/HwyL2QA/A6awc
	E5v8Ty64uvbXJlXTmtC4O2eHJAR4CYfiYuxlZi+bV9ExhP0KhE
X-Received: by 2002:a17:90a:e50:b0:3bb:f56d:6d8d with SMTP id 98e67ed59e1d1-3bbf56d749fmr10283787a91.56.1798517321668;
        Mon, 28 Dec 2026 20:08:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb730ad631sm18960938a91.0.2026.12.28.20.08.41
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:08:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f747a69ac6so46312225ad.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517320; x=1799122120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfZkDVt8QSr8s3JnKJIgscSF0GQ2UeBCgw6HavwWlX0=;
        b=EGGLt/4UitKuRJ6XeVIZ+7cia8KIYtRC2qKGhO7qE+sr6ahZmKwRs1DwH6WJxgZTiN
         k9/YBLI6r5STLsEZ6zcggz0uEBmdVD0aIN5YxKwCTdkGariiYu/GhNbjBKKCLtV8+cDV
         VRzTtF5BB+og6AdRx7v6IGPwoYm5+w5l3wXMs=
X-Forwarded-Encrypted: i=1; AL+hErGrfeiIcFIIOc4E9Ba9pM0JvkUx+zsHOyCnSlPoE6JTqVeocoF2EhYnXX6PmaYRasEzUozvl++yb1+X@vger.kernel.org
X-Received: by 2002:a17:903:46c8:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f7722fcce8mr193894185ad.11.1798517319814;
        Mon, 28 Dec 2026 20:08:39 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f7722fcce8mr193894095ad.11.1798517319344;
        Mon, 28 Dec 2026 20:08:39 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm21341771b3a.30.2026.12.28.20.08.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:08:38 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX11000 v1
Date: Mon, 28 Dec 2026 20:08:37 -0800
Message-ID: <20261229040837.3481129-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218154217.559880-3-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com> <20261218154217.559880-3-kudzo51@gmail.com>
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

On Fri, 18 Dec 2026 16:42:17 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> The TP-Link Archer AX11000 v1 is a router based on the BCM4908, with 1 GiB
> of RAM and 512 MiB of NAND. Describe its buttons, its USB ports, the four
> LAN sockets on the SoC's switch, and the bootloader and firmware
> partitions of its NAND.
> 
> As on the Archer AX6000 v1, the case numbers these LAN sockets in the
> opposite order to the switch ports: socket 1 is port 3.
> 
> Port 7 of the switch is left out for the same reason as on the
> AX6000 v1: the crossbar can connect it to the SerDes, which leads to the
> 2.5G WAN PHY, or to the RGMII pins of the BCM53134, and bcm_sf2 cannot
> route the SerDes yet.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian
