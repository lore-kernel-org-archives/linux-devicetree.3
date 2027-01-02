Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899528;
	b=OEI4tpRPO1POEj/8O0kXTEpyeXefwcu8yarkH+8Hz6w+NuHSQjiVQ16RbygQx/JcSy/d
	 ZPq/WZrMcZhEqIycncOrCjVzyMOOw84Ebt7xlwQRh5PKWaSfVwQkH3Qh1o2LgSlLB6xA7
	 KXlT5fzARg1EayD841L9VUZydmbzgKzqPTQnnC54BSZ4t1eiXQfa/d6y/jlS2bPXQ29d4
	 qDwyY0YWmkzpOjcX37/iPvq+mepmAW0vfS1AIxJav/CHmdQ/ax7Rw6x8uTyDfFAD7Xrno
	 KDcZ716NGTzGAvksDrm6no3FsW4UzTM8keP+ldq8254ZN4WlD0HeQC8AYccOFyOXXPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kFGRE4iJadftcY3pFVo8kyuMBVhn4nBdr8LBX5njxXU=;
	b=MCXd9IIRIbVgmKUvGJJJdnjlNQud/A0b60XjFNG7IbqlGe4FM5pGvB6drZpxUReUROKF
	 Y89CL8FULqCQ8/dazWSdrXWkX8P3paXwI9FCUrND5ENFSngejADvcWHZ2SAb9GSFS/p1p
	 C9iEd379y9ldsmRioPNJSSHozdSob0u5JNh/6PkaO0+pq4Ohkf4e45MrDBwvqFiRJUgW9
	 QxUkTZQaMrOKoVsQlGsppp15CCCLSunzpy4clr7go8LxEufHDJV9bb9VTyy1GHeA99Tdd
	 TfXXYkMcECsPL4ztYz5wCPSL2VineHpp0Z2BytIYu/gnD35AiCkH6H2Lb4bCDHIsUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpiOq02G;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21734606A689
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21734606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpiOq02G
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so11043991eec.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899526; x=1799504326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFGRE4iJadftcY3pFVo8kyuMBVhn4nBdr8LBX5njxXU=;
        b=FpiOq02GBMZO7nOlvxHcF1WrDkkfxXq3Ab9Uqfky/aaSk+DZSSd2OQenwpk+wL/rwq
         QcCtKd8NoPJw1Up1L/M1bZOm7fp0XzwUFOfyRfKNzpQUQgdzEhRIC/kwlUuW+WeGktVY
         2gOJ0HzDM42ufIPsVK3NR7u+DhGRzJCor1EtWBxbd31PJGCqK8J4kxI2QUo0zg7Kajdo
         /alyhsqx9fV1NWegPtKISXIX5VPQTWTsKifQW0QrPhUSZv55cJmZfQfFxij37bE3eHDo
         6sZrZgT7xxpzlvbXZJLvJQDAao8qYWtdk9OlVOKMo6dte3AFCP7lIV24c2zh9fSiaTdJ
         4OPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899526; x=1799504326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFGRE4iJadftcY3pFVo8kyuMBVhn4nBdr8LBX5njxXU=;
        b=UKgZHFnN5mCyDkKJMw2K3okhSmXZWNyweeJTVINKqOk/3f6eE77HdaXI7+CVLepDWM
         xppjruZ3q3QW4OkFGXoZdDZ9XAOqGLb2e8+MpNUmjBY6LnDFWYD9//6iMadSNtgBTs/e
         btOwKVVbAUP0Ihpn2xfsfMoLg1NUG0TqbSrevH7OBP6aMpjJLXFyew1yYqyjEGaZ/lgc
         pM/3nqq5S6cQ8TNlGcEWrjr/l7ITXRyGD401287fg95IAyX4KghJPJKj+kcX0zXhElHs
         Xdk/ikv8AXYYaeBmY2CeCuhpGWcZ9UX65r/WaiOKqwV4xHKGo2ArcxURH0VuM6aVHZAw
         iljw==
X-Forwarded-Encrypted: i=1; AL+hErFiOL5yZ/TSy5gTGirQX2kB7QB83BurT42Hz9UFVuoZg8Ej31buTDLALaViwtJsSCXtaejdHCoL5FVO@vger.kernel.org
X-Gm-Message-State: AB4q+uGCmwcLezPI8VHB/41VwUXqxsDZXQ0hZwa3TAx7/r7mWbEBDzgD
	dgpgSYsaq63Dt74Cb9Bj5tgTk7tOQsCmdnUtwoNFD03r23DV6gp6KygR
X-Gm-Gg: AZFdTZeHLPiX3ffEN3rf1ZrrsizdXP6Xn9q1MegdI3LbXV4lFxBj4WW7Pq7VKDNKqci
	ywnB/dX08/jG0BkIw/7L1jZaxO4c6iSjH87y9x+jj9VAe2tzKet/oSvAGkVPqd4+6xV1Rp9xOs7
	w3p4UuLYNrSOkrZ0D5hEihVOt1nk2114pABrQPhRWQgG7NMJAJCcViFVLLCWXBpNYCHxiR+udMj
	dQJhly82BMGRyxGz10eF4lwcBAYN1ZPaM34t5zuWkifIwnT0YiLlJYDvZYRujbrrXmQE5e+KFxD
	bI75AYU1WUHdxAt7920j8IpZ1jyx4H35eqrs3R9x5O+H5pkPdVMHB0qve56TRbljrUgFW0VEpGN
	Be8EADP6Z03G2ln03+q2G0i9aibYcH9u19qqcsFbxmx3lzQGoOo3YnJ+KICZFn/urUvHexlOSu/
	Fi09MWM30RaoHlbelaXOzJVN7EUWosjbx1uR8TglMwbNCyDTqTrznDt7X96LPsjHbAkwGUvyem/
	C0ravvWp74aRoICcgLsGwz4kW5bkTv3tdVOiYUXRE0FyKVlJIFSHVlTOxip215gmcAWCI9t+l1B
	WN0qh47qViA50L6CIaKjo5f2DphrirWcGclsM/NGgtLIKo2NIegpjvMplgciazf5B+r/sPCiMDY
	Hz99zEM0HoEMarKkL4l9ibO4MmTIhmDYarVasPQ==
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr50086769eec.28.1798899526236;
        Sat, 02 Jan 2027 06:18:46 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm114719848eec.16.2027.01.02.06.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:18:45 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexey Charkov <alchark@flipper.net>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 0/4] Silergy SY6862C power path switch and the FUSB302 sink path
Date: Sat,  2 Jan 2027 19:48:34 +0530
Message-ID: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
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

Hello,

The SY6862C sits between a USB Type-C connector, a 5 V supply and the input
of a battery charger. One of two paths conducts at a time, from the 5 V
supply out to VBUS or from VBUS in to the charger. The CC lines of the port
controller run through it as well.

I found no Linux driver for it. The registers are those of Silergy's
SYV682x, for which the ChromiumOS EC firmware has a driver [1], so this one
may fit those parts too. I can only test the SY6862C.

Patches 1 and 2 add it, with each path as a regulator. A port controller
already takes the 5 V one as vbus-supply. I found nothing in the tree that
switches a sink path through a regulator, so patches 3 and 4 add a
vbus-sink-supply to the FUSB302. Without them, a dual role port does not
charge any more once it has sourced, because turning the 5 V path off
leaves both paths open. That is why I send them together, although they are
for two trees.

The sink path has to be switched when two ports share a charger input. With
the path of an unused port left closed, its VBUS stayed up, held by the
other port.

This is RFC because I would like opinions on these:

- Is a regulator the right thing for the sink path?

- Does vbus-sink-supply belong to the port controller, next to vbus-supply,
  or to the connector?

- The node of the switch is the 5 V path and its vchg child is the other
  one. Would two child nodes be better?

- A board without a battery that runs from this path loses power if the
  regulator core turns it off as unused before a source was found, 30
  seconds after boot, or when TCPM turns it off in a port reset. I have not
  tried to solve that here, and I have no such board. Is there a good way?

Testing

The board is a PamirAI Lapis One (RK3576). It has two ports, each with one
of these switches and an FUSB302, both feeding one charger, and a battery.
With next-20261229 and a source on both ports:

- The sink path of each port stays closed from power-up until FUSB302 and
  TCPM have taken it over, and the board runs from it.
- With the FUSB302 of one port unbound, both paths of its switch are open.
  Bound again, the port gets its contract back and the path is closed.
- Unbinding and binding the switch leaves an open path open, and the other
  port feeds the board through all of it.
- The over-voltage limit from the devicetree is set.

An earlier version of the driver, on v7.4, also turned the 5 V output of an
empty port on and off ten times in a row, and VBUS followed each time.

Not tested: a board without a battery, the 5 V output with this version, a
contract above 5 V and enable-gpios. The driver does not use the interrupt
of the switch, so faults are not reported.

[1] https://chromium.googlesource.com/chromiumos/platform/ec/+/refs/heads/main/driver/ppc/syv682x.h

Utsav Balar (4):
  regulator: dt-bindings: Add Silergy SY6862C
  regulator: Add Silergy SY6862C power path switch driver
  dt-bindings: usb: fcs,fusb302: Add a supply for the sink path
  usb: typec: fusb302: Switch the sink path

 .../bindings/regulator/silergy,sy6862c.yaml   |  85 +++++
 .../devicetree/bindings/usb/fcs,fusb302.yaml  |   4 +
 MAINTAINERS                                   |   6 +
 drivers/regulator/Kconfig                     |  11 +
 drivers/regulator/Makefile                    |   1 +
 drivers/regulator/sy6862c-regulator.c         | 330 ++++++++++++++++++
 drivers/usb/typec/tcpm/fusb302.c              |  47 ++-
 7 files changed, 480 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/regulator/silergy,sy6862c.yaml
 create mode 100644 drivers/regulator/sy6862c-regulator.c


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

