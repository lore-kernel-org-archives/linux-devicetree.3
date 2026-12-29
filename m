Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517303;
	b=I4XeFGyqrNnz6iFWU50JHbDXedQo+smIYjbPf0Vn3hcpHCGFQWQSaCimWL461YqPvvcO
	 In/Th40jJq6BA6sXIGvW+4l3O3vPNHDM35HVw9zwbp4w+2F+2M+IotP85LxDD9HqVj2oV
	 dTDIQLFj7DsHVoHVpt5W7Q9XiwSWnlNLguIzRBOVzdtBP/mq6nuwQOfoCET41mfLIZULl
	 96PBfFi1kxELhwZp4GfkEyZ0jPDYVMBkuqkIWS7li9g1Hevhsup0sEHL1I/Wcg4dnxgK0
	 4PpuH/lKDLK/JSjaf+9aq5lh+PxanqEJG7ugYipj90wKnFLuUGDG3NKGMWAjgeLFAhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517303;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=iVEWPL6eVtqwMzVjnp8WQRtbBrgDb32rtCrTVSUhWU8=;
	b=isSt1mNfJzVYd3eJuylxB2H0Gockj87Mn8gtb27vDyXlCTnqAsuF1fY6HtLRdCF2DpoT
	 G9xD3t9Y8NPaFGMAG1dkDVrtiLBxG/15JmeJtbsZNclk7uTA+5/t/KL/Fwp/2TzAFRNoc
	 ukMLTck3BOGwfacZvfdVKKomuZmKnfl4OosKOId70JkW5g89+u9Fm6hjnThwkXclLD12l
	 kFwdDet7B6oOVraozp5WdAN5ZYQa2PR+QWRMJFzhwDR5dJtZwA4nZDpcolGJhmka7etBs
	 2qdW3Th8FrXlcvaRaYgF5GklXGRyhPtG0BOhoXNcK/uO2sO94cjo0ciEHqBdMNl/JAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="d3XH/U/B";
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F00606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F00606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=d3XH/U/B
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f5a03b2257so36732865ad.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:08:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517303; x=1799122103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVEWPL6eVtqwMzVjnp8WQRtbBrgDb32rtCrTVSUhWU8=;
        b=Ybgk37BgF9ytEontl2f30t0Og/x+f3aG4nSei7jliK8T1g5pesyXp5t6l9p70u5xwK
         4PdwZQbizfQY3woYQhQH1mF5pQfFfM0F1ErDbFmcMuGcwtMQUI8PX1TQYLD9RD8OHVHj
         4n8/zACsJ5zHz5EGn1f2HFm0bw1tHvN548bJ59WnHwi+FFxk/h0pkqDUj8jesT2CGdsl
         5ZH+ctS4DxWSNRIcFX8Ezx45UYisknv2TYsYCZHTcyJBX5h6eeq7inUnBu87FJSTiy+1
         dQTBqvrXQ4EdFK3koUlh6oNGiJUSwUpEmIRMDq4guL6u0ieAnNkJyIHs4Di8+16fls9z
         nSCg==
X-Forwarded-Encrypted: i=1; AL+hErFtCMbPE0Sp0M0UIYbBaxKTNhFTF3CNt3DpNmJ3WdB/TR+1od7PMdeup92ZoE3dY2XTjfxPv3Y0aqnD@vger.kernel.org
X-Gm-Message-State: AB4q+uEC8XvCDOldNXPF8c4oHOwf7d6sz0WxR1hv15hT03U2T6p6QUhj
	hG+jTbTnQ3y5J3kzFI2vSYillaDvZI6u975D5tWx+u02lPnGIYRabqx4j2Ay5b4ju7XOVVotQMT
	Ng0CQ3LC6YvkxZ1Mn1EvECWwo5T5W8kYktWhQxE1jANSNEG7PMwJkG2/JTut0ADFK7FEmlJ+cQe
	ohVHbwLHktJzfTOkmEUrAAuMGkBAV47aBa6OGCIuHad4yUiQbEoa0G+1igLozQNR+ljDAN48iHH
	Gh7QZZW5PWBgHg+vP4LKA==
X-Gm-Gg: AZFdTZdCSja7Yby33ndQ8cnVR3Bx38e5Rxgc5Vo/rGdYkAB8k38rBV7qPMEscrWG3GP
	pEwKljeVsIHHgeYezhvi6Wl5O3N6dd9zRmFYR352wKRXzx6uAZPSirF6Gc4/4ya0QrWReeqLqEv
	dSD32hrDy8XGTezmcCMFVjXAk1AcpDda+W848TntEEnhH4+l3i/OULfEsS7lVQeZ14GREu4F6X8
	yH7vT5BXyc70KuF8poP5/k5Jrke8HeVnNCqzFaUqvepr6PA8Wghc+8HJ91KvlH9xYoutUQPknSo
	3m7RJdi5CyIzXhs/v5J7xOB1kZOxrU7Aec8Jy/1BJ/WhiEdp7uOZE1E6r0fb/sP2H7Gw6U1qWHL
	xfISs4zl1g0Y7Vej0cd9flXNwXbuLbpbB1XbEElI9s+QCAZ4JEFqcshTlEuk0HHVIqbGVZsU74w
	RaOGZz6DJ2GiUz9yb9/mFgQCqF44sxS4MZ44HofpYlrT4fevzFJ3Or0Q==
X-Received: by 2002:a17:902:fc85:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f772300140mr208146375ad.12.1798517302657;
        Mon, 28 Dec 2026 20:08:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f75a36794fsm7918485ad.15.2026.12.28.20.08.22
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:08:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56074375dc5so51431331cf.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 20:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517301; x=1799122101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVEWPL6eVtqwMzVjnp8WQRtbBrgDb32rtCrTVSUhWU8=;
        b=d3XH/U/BgtGiUCxguRmvIjF6c2gLZktr/1So8oKQR/W+hpv3Fk1xfl6dq/tbGHiNLw
         Cg5ORVgYPvfXNPPGLOyfXGcUjDmkEuJZ8oBODX9j2hNuPsimWksZCW3XCuP+Hepk7Jjd
         2V6xyh4VSow9MvsIKGl3CnTZbtYlteRI18pdo=
X-Forwarded-Encrypted: i=1; AL+hErGt1VJC6rdcowey7YPeCnT3NuZ4aPlnADEOan2fCVpvlYjtWn4rByAh11qy3ZlqkdDJHuzOmqOBcuy/@vger.kernel.org
X-Received: by 2002:a05:622a:4cd:b0:560:81ea:ba0f with SMTP id d75a77b69052e-5608f45e4a5mr407161051cf.14.1798517301266;
        Mon, 28 Dec 2026 20:08:21 -0800 (PST)
X-Received: by 2002:a05:622a:4cd:b0:560:81ea:ba0f with SMTP id d75a77b69052e-5608f45e4a5mr407160741cf.14.1798517300877;
        Mon, 28 Dec 2026 20:08:20 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40935sm245984966d6.40.2026.12.28.20.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:08:20 -0800 (PST)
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
Subject: Re: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX11000 v1 based on BCM4908
Date: Mon, 28 Dec 2026 20:08:18 -0800
Message-ID: <20261229040818.3480993-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218154217.559880-2-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com> <20261218154217.559880-2-kudzo51@gmail.com>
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

On Fri, 18 Dec 2026 16:42:16 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> Add the TP-Link Archer AX11000 v1, a router based on the BCM4908.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian
