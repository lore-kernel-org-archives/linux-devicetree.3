Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504269;
	b=4Gms52gaPf99Drz41zNntSVVBeAs7ezh3/q0BsUcVK6+vggTHqzocl6a7/S5Pbncu9cV
	 lh4H3a/mA3XE3QXuOlkUQ8p7YojJXaB4cGr7r0XJjh2kmKw1leDvHqSgEKxkonBIWnRYl
	 xNgJYCEADQ4zPPR3wOWGN7ijy8zFZefYzexexr3elKYs3h96ZuuQnVSWCY6JdkvHZ74G1
	 ADhzUB8U42O8UkLUwJOyyzwMdse/gE4b3+izFk9lJAvvPPT9GA+eI14Slzb5BnGAMv7pp
	 H+X25pVV01OeHbXclZM7BzRW212zPMKwYo6oDVYl/eqzplRA2hjU+ZN6ldn39wGsM2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QDVUYRpgC8kiiFMH4AawbgAbF7RJkggO4ehciZ7kpRo=;
	b=uVfmzS9DJBQY6f9WW8lDDbibV3XZpbiGagOwpNbBBMTBBbW/SyBNnZCWOzP/K2ToPZJa
	 +soJiMcKKAfqSovDwhyQPTVvlENaSUCnmkFDZTOHffrUYfjCC56BNnKpgLXMSzLCJeE64
	 gfeyPqZXlDeLtUTIffXbRaxx/APd6MeyMhmLI+C8rUPwf6caweb/h1CY4+VGsIwS3P9IY
	 BVoRW+Cu5ByMDyC9+39LDlo6G7Tz0oaADOCJoHhJjG5CvAvfqNlbjtrVBNs04PRbbdA57
	 swwvZFpLLr4vU6Cl9jx9Si0GNhYAgOrAHk8GraJWgz21960LvKKM2XcHe+LSbZX1ybA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rJAME8lr;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8323B606A337
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8323B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rJAME8lr
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04bea9a93so5001905ad.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797504268; x=1798109068; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QDVUYRpgC8kiiFMH4AawbgAbF7RJkggO4ehciZ7kpRo=;
        b=rJAME8lrc0TNtCaaTVxLoRqL7lkm+FUinPXuXf91vDdG+mku1xbh5VTEribCSwHkOr
         QJ1kxYFjwY6zY7okJGOg0uSdO6qrOx3dRX6MPI4Mjqfw4Wu4M4XK3+9IGjo38T0EAOp5
         Ojz5hG1anVXrAlDH5YJ2v9vyGdyJ6UtIpEtZLWPHH8Jm6FnifdhMnk9IqD/HRESp2CPU
         kCK0Agor96LEuI4WgQsGoZbr2ioSRthgFsFg318Z7p3BFj9jDjJAyqsRHFYSdBIAY3K5
         T9WOZd6pCHGLLIzDPSBYzx1CJyWvfzRPj2OnG6QgxJrbyU7GAn1nqX7TuWzkCNWEHECX
         zvHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504268; x=1798109068;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QDVUYRpgC8kiiFMH4AawbgAbF7RJkggO4ehciZ7kpRo=;
        b=OXKOSmL5xq3ieuqtvix1Mf6VXxywYmQa/AuP0qA2Zhr8mAxohUgHMtS9rbsDKa2Ol/
         zO/NprVkhH35sYafvXWPggyfvfad8r61joQlRRnX4kuDq9AxhEjA5EOIPlUyr6W3ZmrX
         5xkKALSw5CQlWFIrKWXFuqpkuyJfQ7+wYcRVqaC5/NBlayX4TmIuD/klC5g8VkLeQ99r
         poJXGMe48HC53xb7xJWKaiJdzWGTUGh4ReJBCvEKU4yGlMF4NgVDD7jluDo0aZL9uApd
         e5lnYlQ4UUupQCR8hlEjOkSYFTXATZF8b3vobelLG20tQXHFL6hLwpDFnsbtlqgVQTxe
         7/GA==
X-Forwarded-Encrypted: i=1; AL+hErGZEW/w2Pqk+LgUpjK9nqYaanIc0xj2FCfz3IJ/w5kjUzIB04+AAndHd9yAlnQGBKgifiNGXMTmiyFV@vger.kernel.org
X-Gm-Message-State: AB4q+uHTf7PNcwN0iv/xThW37wtfuuQUdIS28p5zamJQZvUBg3CG9rAz
	+uA8kvmZno2nIJPur8MQgx/bH0+VynMzDzGL3EKEfcZWaoU1qKy5fZSC4bfJLkKyU+o=
X-Gm-Gg: AZFdTZcP83nacP2niQe5dv6tnkUkzmnUoFK8QB0H0Bldq0I+9iFComFKBVdFK7WIvFI
	xAWANplhEZwrFkFm4osMR+l2nr0xlbi4g4dmvTru2xDrn2ITJl2J279qOYTLfgOulJmoGlDPikZ
	w0siyzQtrRtBQhKFKUdidPMrDid+J0+6OgKOEc2WPs5iUQVCDKxrIekYFqFpXfKE+6QvpHO7rJa
	BF8BpyKKVNtyF5AbnlpY2aujZXl3OghZU1gDuvsD6HYdmYD3Cwun49ILQ+OltYAdOYRQB6rj/Op
	HaRqrpuVPrRKhhe1f6lHfB/hDc0YwNAcv/fslIgkyZ72NZQ6ZPY2fLiuUh9jI5ZPKrcq6QPhDu8
	tnH5bzcYh8ObWvln5RZsmjKO9tD4RmuC4Q7Xyk4lnFmkVqUh0dediONAlkkN290kGVnxn6pk4s7
	1Qd6C5LLoA5vaK52CmUItbJSHhN4HxiJIxGunxOx0BJSUA/0ZNdwVavhRf7oUfdlWzxIL/Ms0/h
	TXuHLuZhcXReoJ5klyGpbLCp75FQ0o/QGuq/5YH+0JdXjfcELmSiB6P5LFueQlrO6qEY4dEmnsI
	LpvKB3SqwZiU1UH2b9yAgOyXEFH3aQzSxyoaNJWaa4pUdCWqxipyB8+/mfVWomNMAy0GUwzn6R6
	lqQraUpuWfPyZxks=
X-Received: by 2002:a17:902:d98c:b0:2ed:3d74:b640 with SMTP id d9443c01a7336-2f548ffdb4fmr12611095ad.59.1797504267771;
        Thu, 17 Dec 2026 02:44:27 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8bc0sm71494075ad.65.2026.12.17.02.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:44:27 -0800 (PST)
Date: Thu, 17 Dec 2026 21:44:23 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Yanli Yang <yanli.yang@bedmex.com>
Cc: linux-wireless@vger.kernel.org, johannes@sipsolutions.net, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, zhirunliu@aicsemi.com, 
	dijiaxu@aicsemi.com, chunqiuliu@aicsemi.com, zilinwang@aicsemi.com, 
	cindywang@aicsemi.com, liheng.wei@bedmex.com
Subject: Re: [PATCH wireless-next v6 3/3] wifi: aic: Add the AIC8800D80 and
 D80N FullMAC driver
Message-ID: <4snt7nmheyu3uztoeutvbkmxsdx5gf6ywmuikidkum35kv6kdf@6llhm2kzasoh>
References: <cover.1797474519.git.yanli.yang@bedmex.com>
 <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>

> +	min_idx = 0;
> +	max_idx = NX_VIRT_DEV_MAX;
> +
> +	for (i = min_idx; i < max_idx; i++) {

Could use for_each_set_bit()

> +	unsigned char mac_addr[6];

nit: should be at top of scope

> +	spin_lock_bh(&aicwf_hw->scan_lock);
> +	if (aicwf_hw->scan_request || !aicwf_sdio_scan_activity_get(aicwf_hw)) {
> +		spin_unlock_bh(&aicwf_hw->scan_lock);
> +		return -EBUSY;
> +	}
> +
> +	aicwf_hw->scan_request = request;
> +	WRITE_ONCE(aicwf_hw->scanning, 1);
> +	spin_unlock_bh(&aicwf_hw->scan_lock);

There are quite a few spinlocks all over here that are all used (or
mostly used) in netdev operations / cfg80211 operations that already
have some lock held. The scan state for example is already protected
by the wiphy mutex and introducing further locks would probably just
increase issues down the line.

> +	mutex_lock(&aicwf_vif->conn_mutex);
> +	if (atomic_read(&aicwf_vif->drv_conn_state) == AICWF_DRV_STATUS_DISCONNECTED) {
> +		dev_err(&wiphy->dev, "this\n");
> +		WARN_ON(1);
> +		mutex_unlock(&aicwf_vif->conn_mutex);
> +		return -EBUSY;
> +	}

Could use guard(mutex) for all these to simplify the error handling

> +	if (idx == 0) {
> +		bss = cfg80211_get_bss(wiphy, NULL, aicwf_vif->sta.bssid,
> +				       aicwf_vif->sta.ssid, aicwf_vif->sta.ssid_len,
> +				       dev->ieee80211_ptr->conn_bss_type,
> +				       IEEE80211_PRIVACY_ANY);
> +		if (bss) {
> +			aicwf_vif->sta.capability = bss->capability;
> +			aicwf_vif->sta.b_interval = bss->beacon_interval;
> +			rcu_read_lock();
> +			ies = rcu_dereference(bss->beacon_ies);
> +			if (ies && ies->len > 0) {
> +				tim = cfg80211_find_ie(WLAN_EID_TIM,
> +						       ies->data, ies->len);
> +				if (tim && tim[1] >= 2)
> +					aicwf_vif->sta.dtim_peroid = *(tim + 3);
> +			}
> +			rcu_read_unlock();
> +			cfg80211_put_bss(wiphy, bss);
> +		}
> +		memcpy(mac, aicwf_vif->sta.bssid, ETH_ALEN);
> +		return aicwf_cfg80211_get_station(wiphy, wdev, mac, sinfo);
> +	}
> +	return -ENOENT;

nit: could do:

if (!idx)
	return -ENOENT;

bss = ...

to save you a level of indentation 

> +/*
> + *
> + */

Empty comment?

> +	mem_addr = 0x40500000;
> +
> +	if (aicwf_send_dbg_mem_read_req(aicwf_hw, mem_addr, &rd_mem_addr_cfm))
> +		return -1;
> +
> +	aicwf_hw->chip_id = (u8)(rd_mem_addr_cfm.memdata >> 16);
> +
> +	if (aicwf_send_dbg_mem_read_req(aicwf_hw, 0x00000020, &rd_mem_addr_cfm)) {
> +		dev_err(aicwf_hw->dev, "[0x00000020] rd fail\n");
> +		return -1;

Should use #defines for the magic numbers

> +	tasklet_init(&aicwf_hw->task, aicwf_task, (unsigned long)aicwf_hw);

Tasklets are deprecated, if you need something running in softirq
context you should use the BH workqueue

> +	/* set device pointer for wiphy */
> +	set_wiphy_dev(wiphy, aicwf_hw->dev);

nit: is this comment neccessary :)

> +	struct ieee80211_supported_band *band_5ghz =
> +		wiphy->bands[NL80211_BAND_5GHZ];
> +	struct ieee80211_supported_band *band_2ghz =
> +		wiphy->bands[NL80211_BAND_2GHZ];
> +
> +	int i;
> +	int nss = aicwf_hw->mod_params->nss;
> +	int mcs_map;
> +	int mcs_map_max;
> +	int bw_max;

nit: no space between declarations

> +	if (amsdu) {
> +		aicwf_rxdata_process_amsdu
> +			(aicwf_hw, skb, rxhdr->flags_vif_idx,
> +			&list); /* rxhdr not used below since skb free! */

This is some weird formatting ;)

> +void aicwf_rxdata_process_amsdu(struct aicwf_hw *aicwf_hw, struct sk_buff *skb,
> +				u8 vif_idx, struct sk_buff_head *list)
> +{
> +	unsigned int len_alligned = 0;
> +	unsigned int sublen = 0;
> +	struct sk_buff *sub_skb = NULL;
> +	struct aicwf_vif *aicwf_vif;
> +
> +	/* |amsdu sub1 | amsdu sub2 | ... */
> +	len_alligned = 0;
> +	sublen = 0;
> +	sub_skb = NULL;

You initialise these twice?

> +	while (skb->len >= ETH_HLEN) {
> +		sublen = (skb->data[12] << 8) | (skb->data[13]);

What is this doing?

> +		/* The existing conversion removes six LLC bytes. */
> +		if (sublen < 8 || sublen > skb->len - ETH_HLEN)
> +			break;
> +		if (skb->len > (sublen + 14)) {
> +			len_alligned = roundup(sublen + 14, 4);
> +		} else if (skb->len == (sublen + 14)) {
> +			len_alligned = sublen + 14;
> +		} else {
> +			dev_dbg(aicwf_hw->dev, "accroding to amsdu: this will not happen\n");
> +			break;
> +		}
> +		sub_skb = __dev_alloc_skb(sublen - 6 + 12, GFP_ATOMIC);
> +		if (!sub_skb)
> +			break;
> +		skb_put(sub_skb, sublen - 6 + 12);
> +		memcpy(sub_skb->data, skb->data, MAC_ADDR_LEN);
> +		memcpy(&sub_skb->data[6], &skb->data[6], MAC_ADDR_LEN);
> +		memcpy(&sub_skb->data[12], &skb->data[14 + 6], sublen - 6);

This whole function is very hard to understand, -6 + 12 ? 14 + 16 ?
Some #defines or atleast comments would help significantly.

lachlan
