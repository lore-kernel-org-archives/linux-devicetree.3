Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768379;
	b=oRQVvhYl69jLwMu8p6akvSjXeyjinCwOdjinUjlbmjOcmsjoq3pHgVP3S1LhLjKyrxqq
	 yTClB1peCh4FgslSIJSkif9kF6vupHWCJdgW/05OtRbc/xxpo1CA3jOxDljWni4CQSjZ1
	 2HND/VP6I3zxVvEDVW4zbQIEmA0qc1h21ADYr4AgfGIMGg+SNqUvyJZ4JCF9ezHzy/ppU
	 IgAobbkyFmx0RwkYR7cwnS1Uf2EqLHgUihJ5op+Wihw12P0Vqb+1g1qEDFISNDREqV6gm
	 mE0YqH5iLTucMVvQRSclvqlKEahHYa/Aaa/RvQM16/BS6lbpkEV8Vi2qydhg2Ol8+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
	b=Blx9hqXTv0GXvymFrCL4U+3rpiqkXc5YQj9ShZMLSbqMpUlCh0z+xzXr9Wo7ou3KG3NO
	 DeKWroSDAreoSWHBlyS5tNbJbj4RIMgAVNbsFhmt0OyH7kuQy9FdhnpqFuQbTjTjKW8vi
	 ocQBvAm7OBkuTJU1A2UVfiOYsPo8714swa4EZKvHtnX48S1+LrKEunsDDfEwvsu50ETnL
	 7fzIULhFN+G9umVFIOpHckk0Ujulr0MSRWK5TlW/gaPgXMdiRCaViCOaC2AVlfkTHzkFq
	 8cQN0HpeQmqFbZCaTcMtZno/w60UUmkEI29K1vOiUS0wkDG0UkTn06WwbAmvUOdYYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADxJ0VPp;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4530606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 12:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4530606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADxJ0VPp
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c57aa60091so1012918e87.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 04:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768377; x=1798373177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
        b=ADxJ0VPptMEfWxLV+6BFuvevomFwjrEm26XU47xKtU/fRuBhiXEEV5s9zraSE/qnCz
         W+l+hCRRQ6gQ3M1/wTby9e6nGTIRBmYmNQ+WW1PiIY0RbLkdpwqlZqJl9ty2w4vtmyH1
         riw8vL9p4XUNdfVfnMSRZKk46aUrDMKZ2XPY3U2K/LNmaJqT3BikaAFF9LTrNC6wi+wj
         l/jdEpe4w4939NW9jYlwje8OdgaKWVJGXfqNNTCqNfV03yuP9Y7kyi4doeXwsF+wuwl6
         CAJteAHyuFg0c0XejALC+gheHF+/pfey3zaeS1qw71/C7UJnK946ElwnhqmZrIfp48ud
         16Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768377; x=1798373177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
        b=F7DZTeHpc3QvnGJuUxTgjFXMXWbIB/Xzf5P5UgBaER+ipoJfC4sFzyfr56Hh/CbHOi
         xJxTffVAROJOm2f+5mN3qf8f/0zluAcjBlDU5hYo4rgfMGKIkHGB3haVwUdv2qPThk/n
         I0EpV+D6a2LXJhLJj+A0WhYu62OzL+S98wbZDQspIVWeJBAC7fSNYQUuC5xMJQoiUE4q
         +6c2LT6hDE1c+DHHsyXYpA/Iso6jr5gqSn/EJPZ8sFK9Fmsw+LMXJSgghjmponRKSlrl
         0ZCQpCAXoKWNv2Wpm9VB0ZBeOiFV+sPwsNPz5TvdG/epMYdtF6GrVgLGknE3CDGslwVu
         sRVQ==
X-Forwarded-Encrypted: i=1; AL+hErE/q+koN6VyfcLoWLeM/LPsDkZVew3qkC5cpVG1OPJGa6m1PcLxVRARozCDDhjDjLd1b+1M3AkOCQ4u@vger.kernel.org
X-Gm-Message-State: AB4q+uGRaKI9sa+5mkL/2vHlKd6fFqjqv5D8hbUljSJvyTRtj2Nt6yNl
	XlBwsrjLBa8OfQWfhsxd0Zw3oVPdhwpYiV+cDMQOoKZZLygtTuYqfmHn
X-Gm-Gg: AZFdTZe4IWwx1kqN8bj22xRMCBMZqiuyz20htZDQSRRmN3Ooz3tNSEosj4nmP2tkd30
	sRjwsfRubKcGBh/xl5eRvIJiNvhoBKddJ8NEL39+2pJ+9qAHQ7I3iysxwwPpcGAiUpZyK2BHhRZ
	yQOg5HMR7Jq9pknlWNWm1OHtJNkMkzP1HM7TP4KWHkgBa6JQwye9Qn/J1zv/7DVpSgKcDORHDgx
	X7JCDa3PIDozDJRn8rtvRQUh93UwVcpSzK3iTGoeog4E9REyN5RZPycXEXU8WBU+lV4XJj9wY0R
	yCjX4vN2kXVz7ejokxaVsuCz652plyCcshva2PBZ7zmVLNCeoQtpGmmNg6Yoiu0GQ3FleIfuSnv
	jzXUlVSrja8To/6aTnilI62IDUcrKGgSQ2dJCtfaK31u9mQAWAzbXYVfATWGL00RRFmSf6PXv4n
	m3oE1QoIxOIyvx8POKllU7Ii3jS7oHuaAbikMAt+p4WIKcYFJgmKuraOIzMS6wx+sw+6Wh8vGft
	bmaKDojGKJh+y+5J0gp3bD+6sIISwFIoVBSdzwviCLcR6QB3Qa0hXsbAgdgxDusenSjNAqh+qEO
	0fezW7mk7VO3Uj4HfGeEjy3WJsO+p1aCe6dOwDy94oCq4T9xZh2H4db+AwEY4H5vs21aZVqpz7S
	s9fYk1IBHP5U63wzUrEVDUg99WMSnRern81a5qhACTq57p6T35/s3k7gUU6/g+vA+a03CaME8Ip
	MVGuUmG1Pxpx1gor4zVDs7Muub83FmT2OuEiYQwOOxfnfMpYhTk30Z
X-Received: by 2002:ac2:51c9:0:b0:5be:4754:2297 with SMTP id 2adb3069b0e04-5c580a593cbmr832176e87.58.1797768376612;
        Sun, 20 Dec 2026 04:06:16 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1b4e4sm900429e87.80.2026.12.20.04.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:06:16 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH RFC 00/12] Qualcomm Type-C support for 1st generation
Date: Sun, 20 Dec 2026 14:05:57 +0200
Message-ID: <20261220120557.3030322-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40:19PM +0200, David Heidelberg via B4 Relay wrote:
> VBUS support will be added in a follow-up series after this one is merged.
> Supporting VBUS will likely require refactoring parts of the SMBX charger
> support, which is why it is not included here.

With your PM660 VBUS regulator from linux-next (a56804a01dee and the
pm660_vbus node, 893c94f2df6b) on top of patches 1-7 and the
start_toggling change from my previous mail, the gen1 port also works as
a source and as a DRP on the Mi 9 SE (SDM712, PM660). The board DT has
pm660_vbus at 0.5-1.5 A and a connector with power-role "dual",
try-power-role "sink", vbus-supply = <&pm660_vbus>, one source PDO of
5 V 1.5 A, and data-role "dual" with the dwc3 role switch.

- Two bus-powered USB-C hubs, one with an SR9900 and one with a CH397
  Ethernet adapter: SRC_ATTACHED, VBUS on, the hub requests the 5 V
  1.5 A PDO and Discover Identity, SVIDs and Modes complete. The phone
  is the USB host and Ethernet runs without loss (the first hub in both
  plug orientations). The second hub also shows Ra, and TCPM turned
  VCONN on.
- A flash drive on a USB-C to USB-A adapter (no PD): Rp 1.5 A, 23 MB/s
  reads.
- Unplugging while sourcing turns VBUS off at once, back to toggling.
- A charger plugged into the first hub while the phone powers it: the
  hub detaches and comes back as a source with PD 5 V 3 A, the phone
  becomes the sink and the hub's DR_Swap makes it the host again, in
  under a second. With the charger removed from either hub, the phone
  is the source again within 1.5 s.
- Booting with a bus-powered hub attached: SRC_ATTACHED 6.3 s into the
  boot.
- A power-off while sourcing stays off, and the hub's charger coming
  back powers the phone on (PON reason USB_CHG).

On the SMBX side nothing was needed here. While the OTG boost drives
VBUS, the USBIN plugin bit (INT_RT_STS bit 4) stays clear and
POWER_PATH_STATUS has no USE_USBIN, so qcom_smbx reports offline and
discharging and never reruns APSD. The regulator sets 1.5 A once at
probe. Downstream qpnp-smb2 on PM660 also starts the boost with a slow
soft start (DC_ENG_SSUPPLY_CFG2) and at 250 mA until
BOOST_SOFTSTART_DONE (OTG_WA), but neither hub nor the drive tripped
over-current without that.

One timing detail in 06/12: each source attach first goes through
Try.SNK and back, toggles once more and attaches about 0.8 s later:

  state change SRC_ATTACH_WAIT -> SNK_TRY [delayed 200 ms]
  state change SNK_TRY -> SNK_TRY_WAIT [delayed 100 ms]
  state change SNK_TRY_WAIT -> SRC_TRYWAIT [rev3 NONE_AMS]
  state change SRC_TRYWAIT -> SRC_TRYWAIT_UNATTACHED [delayed 100 ms]
  state change SRC_TRYWAIT_UNATTACHED -> SNK_UNATTACHED [rev3 NONE_AMS]
  Start toggling
  state change TOGGLING -> SRC_ATTACH_WAIT [rev3 NONE_AMS]
  state change SRC_ATTACH_WAIT -> SRC_ATTACHED [delayed 200 ms]

No CC change reaches TCPM within SRC_TRYWAIT's 100 ms. I suspect the
gen1 attach debounce (get_cc waits for TYPEC_DEBOUNCE_DONE) is longer
than that. It's harmless here, but it may matter with hardware Try.SNK
also enabled in start_toggling.

Thanks,
Andrey
